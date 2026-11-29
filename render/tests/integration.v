// XRender regression fixture. Run on Xvfb with a 24-bit screen, and again with
// `-extension RENDER` and the --unavailable argument.
module main

import os
import vx11
import vx11.render

#include "@VMODROOT/render/tests/trap.h"

fn C.vx11_render_trap_begin(&vx11.Display)
fn C.vx11_render_trap_end(&vx11.Display) i32

const transparent = render.Color{}
const red = render.Color{
	red:   0xffff
	alpha: 0xffff
}
const green = render.Color{
	green: 0xffff
	alpha: 0xffff
}
const blue = render.Color{
	blue:  0xffff
	alpha: 0xffff
}
const white = render.Color{
	red:   0xffff
	green: 0xffff
	blue:  0xffff
	alpha: 0xffff
}
const black = render.Color{
	alpha: 0xffff
}

fn pixel(c &vx11.Connection, drawable vx11.Drawable, x int, y int) !u32 {
	image := vx11.get_image(c.raw()!, drawable, i32(x), i32(y), 1, 1, vx11.x_all_planes, vx11.z_pixmap)
	if image == unsafe { nil } { return error('cannot read pixel ${x},${y}') }
	defer { vx11.destroy_image(image) }
	return u32(vx11.get_pixel(image, 0, 0))
}

fn main() {
	mut c := vx11.connect('')!
	if '--unavailable' in os.args {
		assert !render.available(c)!
		mut rejected := false
		render.bind(c) or { rejected = err.msg().contains('unavailable') }
		assert rejected
		c.close()
		mut closed := false
		render.available(c) or { closed = true }
		assert closed
		println('XRender unavailable: OK')
		return
	}
	rr := render.bind(c)!
	assert rr.supports(0, 11)
	d := c.raw()!
	root := c.root()!
	check_formats(rr)!
	check_filters_and_colors(rr, root)!

	argb := rr.standard_format(render.standard_argb32)!
	pixmap := vx11.create_pixmap(d, vx11.Drawable(root), 64, 64, 32)
	mut dst := rr.create_picture(vx11.Drawable(pixmap), argb)!
	assert dst.width == 64 && dst.height == 64 && dst.depth == 32
	mut mismatch := false
	rr.create_picture(vx11.Drawable(pixmap), rr.default_format()!) or {
		mismatch = err.msg().contains('depth')
	}
	assert mismatch
	draw := vx11.Drawable(pixmap)

	// Fills, solid sources and compositing.
	dst.fill(render.op_src, transparent, [render.Rectangle{0, 0, 64, 64}])!
	dst.fill(render.op_src, red, [render.Rectangle{0, 0, 16, 16}])!
	mut bad_op := false
	dst.fill(99, red, [render.Rectangle{0, 0, 1, 1}]) or { bad_op = err.msg().contains('operator') }
	assert bad_op
	mut blue_fill := rr.solid_fill(blue)!
	dst.composite(render.op_over, blue_fill, dst_x: 16, width: 16, height: 16)!
	c.sync()!
	assert pixel(c, draw, 5, 5)! == 0xffff0000
	assert pixel(c, draw, 20, 5)! == 0xff0000ff
	assert pixel(c, draw, 40, 5)! == 0

	// Gradients: source coordinates follow src_x/src_y, not the destination.
	mut linear := rr.linear_gradient(render.Point{32, 0}, render.Point{64, 0}, [
		render.ColorStop{0, black},
		render.ColorStop{1, white},
	])!
	dst.composite(render.op_src, linear, src_x: 32, dst_x: 32, width: 32, height: 16)!
	mut radial := rr.radial_gradient(render.Point{8, 24}, 0, render.Point{8, 24}, 8, [
		render.ColorStop{0, white},
		render.ColorStop{1, black},
	])!
	dst.composite(render.op_src, radial, src_y: 16, dst_y: 16, width: 16, height: 16)!
	mut conical := rr.conical_gradient(render.Point{24, 24}, 0, [
		render.ColorStop{0, red},
		render.ColorStop{1, blue},
	])!
	dst.composite(render.op_src, conical,
		src_x:  16
		src_y:  16
		dst_x:  16
		dst_y:  16
		width:  16
		height: 16
	)!
	c.sync()!
	dark := pixel(c, draw, 34, 8)! & 0xff
	middle := pixel(c, draw, 48, 8)! & 0xff
	light := pixel(c, draw, 62, 8)! & 0xff
	assert dark < middle && middle < light, 'linear gradient ${dark} ${middle} ${light}'
	assert pixel(c, draw, 8, 24)! & 0xff > pixel(c, draw, 1, 17)! & 0xff
	assert pixel(c, draw, 24, 24)! >> 24 == 0xff
	mut same_points := false
	rr.linear_gradient(render.Point{1, 1}, render.Point{1, 1}, [render.ColorStop{0, red}]) or {
		same_points = true
	}
	assert same_points
	mut negative := false
	rr.radial_gradient(render.Point{}, -1, render.Point{}, 1, [render.ColorStop{0, red}]) or {
		negative = true
	}
	assert negative

	// Transforms and filters: scale a 2x2 source to 8x8 with nearest sampling.
	tile := vx11.create_pixmap(d, vx11.Drawable(root), 2, 2, 32)
	mut source := rr.create_picture(vx11.Drawable(tile), argb)!
	source.fill(render.op_src, red, [render.Rectangle{0, 0, 1, 1}])!
	source.fill(render.op_src, green, [render.Rectangle{1, 0, 1, 1}])!
	source.fill(render.op_src, blue, [render.Rectangle{0, 1, 1, 1}])!
	source.fill(render.op_src, white, [render.Rectangle{1, 1, 1, 1}])!
	source.set_transform(render.scale_transform(0.25, 0.25)!)!
	source.set_filter(render.filter_nearest, [])!
	dst.composite(render.op_src, source, dst_y: 32, width: 8, height: 8)!
	c.sync()!
	assert pixel(c, draw, 1, 33)! == 0xffff0000
	assert pixel(c, draw, 6, 33)! == 0xff00ff00
	assert pixel(c, draw, 1, 38)! == 0xff0000ff
	assert pixel(c, draw, 6, 38)! == 0xffffffff
	mut no_params := false
	source.set_filter(render.filter_bilinear, [render.Fixed(1)]) or { no_params = true }
	assert no_params
	mut unknown := false
	source.set_filter('no-such-filter', []) or { unknown = err.msg().contains('no "no-such-filter"') }
	assert unknown
	mut short_kernel := false
	source.set_filter(render.filter_convolution, [render.fixed(3), render.fixed(3), 0]) or {
		short_kernel = true
	}
	assert short_kernel
	mut kernel := []render.Fixed{len: 11}
	kernel[0], kernel[1], kernel[6] = render.fixed(3), render.fixed(3), render.fixed(1)
	source.set_filter(render.filter_convolution, kernel)!
	source.set_filter(render.filter_fast, [])!
	linear.set_filter(render.filter_good, [])!
	source.set_repeat(render.repeat_pad)!
	source.set_transform(render.identity_transform())!
	source.set_component_alpha(false)!

	// Clipping.
	dst.set_clip([render.Rectangle{8, 32, 8, 8}])!
	dst.fill(render.op_src, green, [render.Rectangle{8, 32, 24, 24}])!
	dst.clear_clip()!
	c.sync()!
	assert pixel(c, draw, 10, 34)! == 0xff00ff00
	assert pixel(c, draw, 20, 34)! == 0
	dst.set_clip([])!
	dst.fill(render.op_src, red, [render.Rectangle{20, 34, 1, 1}])!
	dst.clear_clip()!
	c.sync()!
	assert pixel(c, draw, 20, 34)! == 0

	// Polygons and triangles accumulate antialiased edges in an A8 mask.
	mut red_fill := rr.solid_fill(red)!
	dst.fill(render.op_src, transparent, [render.Rectangle{32, 32, 32, 32}])!
	dst.polygon(render.op_over, red_fill, [render.Point{32, 32}, render.Point{64, 32},
		render.Point{32, 64}])!
	dst.triangles(render.op_over, blue_fill, [render.Point{48, 48}, render.Point{64, 48},
		render.Point{64, 64}], antialias: false)!
	c.sync()!
	assert pixel(c, draw, 36, 36)! == 0xffff0000
	assert pixel(c, draw, 62, 50)! == 0xff0000ff
	assert pixel(c, draw, 50, 62)! == 0
	mut few_points := false
	dst.polygon(render.op_over, red_fill, [render.Point{0, 0}, render.Point{1, 1}]) or {
		few_points = true
	}
	assert few_points
	mut uneven := false
	dst.triangles(render.op_over, red_fill, [render.Point{0, 0}]) or { uneven = true }
	assert uneven

	// Glyph sets: A8 images with rows padded to 32 bits.
	a8 := rr.standard_format(render.standard_a8)!
	mut glyphs := rr.create_glyph_set(a8)!
	assert glyphs.stride(4) == 4
	glyphs.add(1, render.GlyphInfo{ width: 4, height: 4, xOff: 4 }, []u8{len: 16, init: 0xff})!
	glyphs.add(2, render.GlyphInfo{ width: 2, height: 2, xOff: 2 }, []u8{len: 8, init: 0xff})!
	mut bad_image := false
	glyphs.add(3, render.GlyphInfo{ width: 4, height: 4 }, []u8{len: 15}) or { bad_image = true }
	assert bad_image
	assert glyphs.contains(1) && !glyphs.contains(3)
	assert glyphs.info(2)?.xOff == 2
	dst.fill(render.op_src, transparent, [render.Rectangle{0, 48, 32, 16}])!
	dst.glyphs(render.op_over, red_fill, glyphs, 0, 48, [render.Glyph(1), 1, 99])!
	c.sync()!
	assert pixel(c, draw, 6, 50)! == 0xffff0000
	assert pixel(c, draw, 9, 50)! == 0
	glyphs.remove([render.Glyph(2)])!
	mut not_added := false
	glyphs.remove([render.Glyph(2)]) or { not_added = true }
	assert not_added

	// Cursors.
	cursor := rr.create_cursor(source, 1, 1)!
	animated := rr.create_anim_cursor([render.CursorFrame{cursor, 100},
		render.CursorFrame{cursor, 200}])!
	mut outside := false
	rr.create_cursor(source, 2, 0) or { outside = true }
	assert outside
	mut sourceless := false
	rr.create_cursor(linear, 0, 0) or { sourceless = true }
	assert sourceless
	vx11.free_cursor(d, animated)
	vx11.free_cursor(d, cursor)

	// Window pictures use the window visual's format; close them before the window.
	mut window := c.new_window(width: 40, height: 30)!
	mut on_window := rr.window_picture(window.id)!
	on_window.fill(render.op_src, green, [render.Rectangle{0, 0, 40, 30}])!
	on_window.close()
	window.destroy()

	check_raw_calls(c, dst, argb, a8, glyphs)!

	// Lifetimes: closing is idempotent and closed handles report errors.
	glyphs.close()
	glyphs.close()
	mut glyphs_closed := false
	glyphs.id() or { glyphs_closed = err.msg().contains('closed') }
	assert glyphs_closed
	mut sources := [linear, radial, conical, blue_fill, red_fill]
	for mut p in sources {
		p.close()
	}
	assert linear.id() or { 0 } == 0
	source.close()
	dst.close()
	dst.close()
	mut picture_closed := false
	dst.fill(render.op_src, red, [render.Rectangle{0, 0, 1, 1}]) or {
		picture_closed = err.msg().contains('closed')
	}
	assert picture_closed
	vx11.free_pixmap(d, tile)
	vx11.free_pixmap(d, pixmap)
	mut leftover := rr.solid_fill(red)!
	c.sync()!
	c.close()
	leftover.close()
	mut connection_closed := false
	rr.formats() or { connection_closed = err.msg().contains('closed') }
	assert connection_closed
	println('XRender OK: formats, filters, colors, fills, gradients, transforms, clipping, polygons, glyphs, cursors, raw calls, lifetimes')
}

fn check_formats(rr &render.Extension) ! {
	formats := rr.formats()!
	argb := rr.standard_format(render.standard_argb32)!
	assert argb.depth == 32 && argb.@type == render.pict_type_direct
	assert argb.direct.alpha == 24 && argb.direct.alphaMask == 0xff
	assert formats.any(it.id == argb.id)
	for kind in [render.standard_rgb24, render.standard_a8, render.standard_a1] {
		f := rr.standard_format(kind)!
		assert formats.any(it.id == f.id)
	}
	// Servers without depth-4 pixmaps, such as Xvfb, have no A4 format.
	if a4 := rr.standard_format(render.standard_a4) {
		assert a4.depth == 4
	}
	mut invalid := false
	rr.standard_format(render.standard_num) or { invalid = true }
	assert invalid
	assert rr.default_format()!.depth == 24
	template := render.Format{
		@type: render.pict_type_direct
		depth: 8
	}
	a8 := rr.find_format(render.format_type | render.format_depth, template, 0) or {
		return error('no direct depth-8 format')
	}
	assert a8.depth == 8
	assert rr.find_format(render.format_id, render.Format{}, 0) == none
	indexed := formats.filter(it.@type == render.pict_type_indexed)
	if indexed.len > 0 {
		assert rr.index_values(indexed[0])!.len > 0
	}
	mut direct := false
	rr.index_values(argb) or { direct = err.msg().contains('not indexed') }
	assert direct
	assert rr.subpixel_order(0)! == render.subpixel_unknown
	rr.set_subpixel_order(0, render.subpixel_horizontal_rgb)!
	assert rr.subpixel_order(0)! == render.subpixel_horizontal_rgb
	rr.set_subpixel_order(0, render.subpixel_unknown)!
	mut bad_screen := false
	rr.subpixel_order(1) or { bad_screen = true }
	assert bad_screen
}

fn check_filters_and_colors(rr &render.Extension, root vx11.Window) ! {
	filters := rr.filters(vx11.Drawable(root))!
	for name in [render.filter_nearest, render.filter_bilinear, render.filter_convolution] {
		assert filters.any(it.name == name && it.alias == ''), name
	}
	assert filters.any(it.name == render.filter_fast && it.alias == render.filter_nearest)
	assert filters.any(it.name == render.filter_good && it.alias != '')
	named := rr.parse_color('red')!
	assert named.red == 0xffff && named.green == 0 && named.alpha == 0xffff
	half := rr.parse_color('rgba:ffff/0000/0000/8000')!
	assert half.alpha == 0x8000 && half.red == 0x8000
	mut bad := false
	rr.parse_color('no such color') or { bad = true }
	assert bad
}

// check_raw_calls exercises the raw entry points that the helpers do not use.
fn check_raw_calls(c &vx11.Connection, dst &render.PictureHandle, argb render.Format, a8 render.Format, glyphs &render.GlyphSetHandle) ! {
	d := c.raw()!
	root := c.root()!
	dst_id := dst.id()!
	glyph_set := glyphs.id()!
	mut events := i32(0)
	mut errors := i32(0)
	assert render.query_extension(d, &events, &errors) != 0
	assert render.query_formats(d) != 0
	visual := render.find_visual_format(d, vx11.default_visual(d, 0))
	assert visual != unsafe { nil } && visual.depth == 24
	color := render.Color{ red: 0xffff, alpha: 0xffff }
	render.fill_rectangle(d, render.op_src, dst_id, &color, 0, 0, 1, 1)
	solid := render.create_solid_fill(d, &color)
	rect := vx11.XRectangle{ x: 0, y: 0, width: 4, height: 4 }
	region := vx11.create_region()
	vx11.union_rect_with_region(&rect, region, region)
	render.set_picture_clip_region(d, dst_id, region)
	vx11.destroy_region(region)
	clear := render.PictureAttributes{}
	render.change_picture(d, dst_id, render.cp_clip_mask, &clear)
	// Glyph strings and element lists in every width.
	text8 := c'\x01'
	text16 := [u16(1)]
	text32 := [u32(1)]
	render.composite_string8(d, render.op_over, solid, dst_id, &a8, glyph_set, 0, 0, 0, 60, text8, 1)
	render.composite_string16(d, render.op_over, solid, dst_id, &a8, glyph_set, 0, 0, 4, 60, text16.data, 1)
	elt8 := render.GlyphElt8{ glyphset: glyph_set, chars: text8, nchars: 1, xOff: 8, yOff: 60 }
	elt16 := render.GlyphElt16{ glyphset: glyph_set, chars: text16.data, nchars: 1, xOff: 12, yOff: 60 }
	elt32 := render.GlyphElt32{ glyphset: glyph_set, chars: text32.data, nchars: 1, xOff: 16, yOff: 60 }
	render.composite_text8(d, render.op_over, solid, dst_id, &a8, 0, 0, 0, 0, &elt8, 1)
	render.composite_text16(d, render.op_over, solid, dst_id, &a8, 0, 0, 0, 0, &elt16, 1)
	render.composite_text32(d, render.op_over, solid, dst_id, &a8, 0, 0, 0, 0, &elt32, 1)
	// libXrender sends ReferenceGlyphSet with renderproto's wrong 24-byte size,
	// so current servers answer BadLength. Accept a fixed library as well.
	C.vx11_render_trap_begin(d)
	referenced := render.reference_glyph_set(d, glyph_set)
	status := C.vx11_render_trap_end(d)
	assert referenced != 0 && status in [0, vx11.bad_length]
	if status == 0 {
		render.free_glyph_set(d, referenced)
	}
	// Trapezoids, strips, fans and traps.
	f := render.fixed
	trap := render.Trapezoid{
		top:    f(40)
		bottom: f(44)
		left:   render.LineFixed{render.PointFixed{f(40), f(40)}, render.PointFixed{f(40), f(44)}}
		right:  render.LineFixed{render.PointFixed{f(44), f(40)}, render.PointFixed{f(44), f(44)}}
	}
	render.composite_trapezoids(d, render.op_over, solid, dst_id, &a8, 0, 0, &trap, 1)
	strip := [render.PointFixed{f(40), f(50)}, render.PointFixed{f(44), f(50)},
		render.PointFixed{f(40), f(54)}, render.PointFixed{f(44), f(54)}]
	render.composite_tri_strip(d, render.op_over, solid, dst_id, &a8, 0, 0, strip.data, i32(strip.len))
	render.composite_tri_fan(d, render.op_over, solid, dst_id, unsafe { nil }, 0, 0, strip.data, 3)
	mask_pixmap := vx11.create_pixmap(d, vx11.Drawable(root), 8, 8, 8)
	mask := render.create_picture(d, vx11.Drawable(mask_pixmap), &a8, 0, unsafe { nil })
	traps := render.Trap{
		top:    render.SpanFix{f(0), f(8), f(0)}
		bottom: render.SpanFix{f(0), f(8), f(8)}
	}
	render.add_traps(d, mask, 0, 0, &traps, 1)
	render.composite(d, render.op_over, solid, mask, dst_id, 0, 0, 0, 0, 56, 56, 8, 8)
	// Raw filters, gradients and cursors.
	filters := render.query_filters(d, vx11.Drawable(root))
	assert filters != unsafe { nil } && filters.nfilter >= 3
	vx11.free(filters)
	stops := [render.Fixed(0), f(1)]
	colors := [color, color]
	linear := render.LinearGradient{render.PointFixed{0, 0}, render.PointFixed{f(1), 0}}
	radial := render.RadialGradient{render.Circle{0, 0, 0}, render.Circle{0, 0, f(1)}}
	conical := render.ConicalGradient{render.PointFixed{0, 0}, f(90)}
	pictures := [
		render.create_linear_gradient(d, &linear, stops.data, colors.data, 2),
		render.create_radial_gradient(d, &radial, stops.data, colors.data, 2),
		render.create_conical_gradient(d, &conical, stops.data, colors.data, 2),
	]
	cursor_pixmap := vx11.create_pixmap(d, vx11.Drawable(root), 4, 4, 32)
	cursor_picture := render.create_picture(d, vx11.Drawable(cursor_pixmap), &argb, 0, unsafe { nil })
	cursor := render.create_cursor(d, cursor_picture, 0, 0)
	frames := [render.AnimCursor{ cursor: cursor, delay: 50 }]
	animated := render.create_anim_cursor(d, 1, frames.data)
	assert cursor != 0 && animated != 0
	vx11.free_cursor(d, animated)
	vx11.free_cursor(d, cursor)
	render.free_picture(d, cursor_picture)
	for p in pictures {
		assert p != 0
		render.free_picture(d, p)
	}
	render.free_picture(d, mask)
	render.free_picture(d, solid)
	vx11.free_pixmap(d, cursor_pixmap)
	vx11.free_pixmap(d, mask_pixmap)
	c.sync()!
}
