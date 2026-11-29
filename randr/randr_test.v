module randr

import vx11

#include "@VMODROOT/randr/tests/abi.h"

fn C.vx11_rr_test_fill_mode(&XRRModeInfo)
fn C.vx11_rr_test_fill_output(&XRROutputInfo)
fn C.vx11_rr_test_fill_crtc_event(&XRRCrtcChangeNotifyEvent)
fn C.vx11_rr_test_fill_screen_event(&XRRScreenChangeNotifyEvent)
fn C.vx11_rr_test_fill_property(&XRRPropertyInfo, &vx11.CLong)

fn test_c_long_and_short_field_widths() {
	mut m := XRRModeInfo{ name: unsafe { nil } }
	C.vx11_rr_test_fill_mode(&m)
	id := m.id
	clock := m.dotClock
	flags := m.modeFlags
	v_total := m.vTotal
	assert id == RRMode(~vx11.CULong(0))
	assert clock == ~vx11.CULong(0)
	assert flags == ModeFlags(~vx11.CULong(0))
	assert v_total == ~u32(0)
	mut o := XRROutputInfo{ name: unsafe { nil }, crtcs: unsafe { nil }, clones: unsafe { nil }, modes: unsafe { nil } }
	C.vx11_rr_test_fill_output(&o)
	time := o.timestamp
	mm := o.mm_height
	status := o.connection
	order := o.subpixel_order
	preferred := o.npreferred
	assert time == vx11.Time(~vx11.CULong(0))
	assert mm == ~vx11.CULong(0)
	assert status == ConnectionStatus(0xffff)
	assert order == SubpixelOrder(0xffff)
	assert preferred == i32(-2147483648)
	mut values := [vx11.CLong(0)]
	mut p := XRRPropertyInfo{ values: unsafe { nil } }
	C.vx11_rr_test_fill_property(&p, values.data)
	first := unsafe { p.values[0] }
	assert first == -(vx11.CLong(1) << (sizeof(vx11.CLong) * 8 - 1))
	assert p.immutable == 1
}

fn test_event_layouts_fit_xevent() {
	assert sizeof(XRRScreenChangeNotifyEvent) <= sizeof(vx11.XEvent)
	assert sizeof(XRRNotifyEvent) <= sizeof(vx11.XEvent)
	assert sizeof(XRROutputChangeNotifyEvent) <= sizeof(vx11.XEvent)
	assert sizeof(XRRCrtcChangeNotifyEvent) <= sizeof(vx11.XEvent)
	assert sizeof(XRROutputPropertyNotifyEvent) <= sizeof(vx11.XEvent)
	assert sizeof(XRRProviderChangeNotifyEvent) <= sizeof(vx11.XEvent)
	assert sizeof(XRRProviderPropertyNotifyEvent) <= sizeof(vx11.XEvent)
	assert sizeof(XRRResourceChangeNotifyEvent) <= sizeof(vx11.XEvent)
}

fn test_event_decoding_checks_type_and_subtype() {
	e := &Extension{ connection: unsafe { nil }, event_base: 89, error_base: 147, major: 1, minor: 6 }
	mut raw := vx11.XEvent{}
	C.vx11_rr_test_fill_crtc_event(unsafe { &XRRCrtcChangeNotifyEvent(&raw) })
	unsafe {
		raw.@type = 89 + notify
		(&XRRNotifyEvent(&raw)).subtype = notify_crtc_change
	}
	event := vx11.Event{ kind: 89 + notify, raw: raw }
	crtc := e.crtc_change(event) or { panic('missing CRTC change') }
	rotation := crtc.rotation
	height := crtc.height
	assert crtc.crtc == RRCrtc(~vx11.CULong(0))
	assert rotation == Rotation(0xffff)
	assert crtc.x == i32(-2147483648)
	assert height == ~u32(0)
	assert e.output_change(event) == none
	assert e.screen_change(event) == none
	assert e.crtc_change(vx11.Event{ kind: 90 + notify, raw: raw }) == none
	mut screen_raw := vx11.XEvent{}
	C.vx11_rr_test_fill_screen_event(unsafe { &XRRScreenChangeNotifyEvent(&screen_raw) })
	screen := e.screen_change(vx11.Event{ kind: 89, raw: screen_raw }) or { panic('missing screen change') }
	size_index := screen.size_index
	assert screen.config_timestamp == vx11.Time(~vx11.CULong(0))
	assert size_index == SizeID(0xffff)
	assert screen.mheight == i32(-2147483648)
}

fn test_rotation_validation() {
	assert valid_rotation(rotate_0)
	assert valid_rotation(rotate_270 | reflect_x | reflect_y)
	assert !valid_rotation(0)
	assert !valid_rotation(rotate_0 | rotate_90)
	assert !valid_rotation(reflect_x)
	assert !valid_rotation(Rotation(64) | rotate_0)
	assert swaps_axes(rotate_90 | reflect_y)
	assert !swaps_axes(rotate_180)
}

fn test_mode_refresh_rate() {
	vga := ModeInfo{ dot_clock: 25175000, h_total: 800, v_total: 525 }
	assert vga.refresh_rate() > 59.93 && vga.refresh_rate() < 59.95
	interlaced := ModeInfo{ dot_clock: 74250000, h_total: 2200, v_total: 1125, flags: interlace }
	assert interlaced.refresh_rate() == 60.0
	doubled := ModeInfo{ dot_clock: 25175000, h_total: 800, v_total: 525, flags: double_scan }
	assert doubled.refresh_rate() < 30.0
	assert ModeInfo{ dot_clock: 1000 }.refresh_rate() == 0
}

fn test_identity_transform() {
	t := identity_transform()
	for row in 0 .. 3 {
		for col in 0 .. 3 {
			assert t.matrix[row][col] == if row == col { 65536 } else { 0 }
		}
	}
}

fn test_snapshot_lookups() {
	r := Resources{
		crtcs:   [CrtcInfo{ id: 10, mode: 30 }, CrtcInfo{ id: 11 }]
		outputs: [OutputInfo{ id: 20, name: 'DP-1', crtc: 10, modes: [RRMode(30), 31], preferred: 1 }]
		modes:   [ModeInfo{ id: 30, name: '1920x1080' }, ModeInfo{ id: 31, name: '1280x720' }]
	}
	assert r.output_named('DP-1')?.id == 20
	assert r.output_named('HDMI-1') == none
	assert r.crtc(10)?.enabled()
	assert !r.crtc(11)?.enabled()
	assert r.mode(31)?.name == '1280x720'
	assert r.mode_named('1920x1080')?.id == 30
	assert r.output(20)?.preferred_modes() == [RRMode(30)]
	assert r.output(20)?.connected()
}

fn test_list_copy_validation() {
	values := [u16(1), 2, 3]
	assert copy_list(&u16(values.data), 3)! == values
	assert copy_list(&u16(unsafe { nil }), 0)!.len == 0
	if _ := copy_list(&u16(unsafe { nil }), 1) {
		assert false
	}
	if _ := copy_list(&u16(values.data), -1) {
		assert false
	}
	assert c_string(c'HDMI-1', 4) == 'HDMI'
	assert c_string(unsafe { nil }, 3) == ''
}

fn test_status_messages() {
	assert status_error('CRTC configuration', set_config_invalid_config_time).msg().contains('query it again')
	assert status_error('panning', 9).msg() == 'panning failed: status 9'
}
