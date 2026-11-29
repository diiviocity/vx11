// Generated from the installed X11/Xft/Xft.h.
module xft

import vx11
import vx11.fontconfig

fn C.XftColorAllocName(arg0 &vx11.Display, arg1 &vx11.Visual, arg2 vx11.Colormap, arg3 &char, arg4 &XftColor) i32

// XftColorAllocName: ownership and return codes follow the C library.
pub fn color_alloc_name(arg0 &vx11.Display, arg1 &vx11.Visual, arg2 vx11.Colormap, arg3 &char, arg4 &XftColor) i32 {
	return C.XftColorAllocName(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftColorAllocValue(arg0 &vx11.Display, arg1 &vx11.Visual, arg2 vx11.Colormap, arg3 &XRenderColor, arg4 &XftColor) i32

// XftColorAllocValue: ownership and return codes follow the C library.
pub fn color_alloc_value(arg0 &vx11.Display, arg1 &vx11.Visual, arg2 vx11.Colormap, arg3 &XRenderColor, arg4 &XftColor) i32 {
	return C.XftColorAllocValue(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftColorFree(arg0 &vx11.Display, arg1 &vx11.Visual, arg2 vx11.Colormap, arg3 &XftColor)

// XftColorFree: ownership and return codes follow the C library.
pub fn color_free(arg0 &vx11.Display, arg1 &vx11.Visual, arg2 vx11.Colormap, arg3 &XftColor) {
	C.XftColorFree(arg0, arg1, arg2, arg3)
}

fn C.XftDefaultHasRender(arg0 &vx11.Display) i32

// XftDefaultHasRender: ownership and return codes follow the C library.
pub fn default_has_render(arg0 &vx11.Display) i32 {
	return C.XftDefaultHasRender(arg0)
}

fn C.XftDefaultSet(arg0 &vx11.Display, arg1 &fontconfig.FcPattern) i32

// XftDefaultSet: ownership and return codes follow the C library.
pub fn default_set(arg0 &vx11.Display, arg1 &fontconfig.FcPattern) i32 {
	return C.XftDefaultSet(arg0, arg1)
}

fn C.XftDefaultSubstitute(arg0 &vx11.Display, arg1 i32, arg2 &fontconfig.FcPattern)

// XftDefaultSubstitute: ownership and return codes follow the C library.
pub fn default_substitute(arg0 &vx11.Display, arg1 i32, arg2 &fontconfig.FcPattern) {
	C.XftDefaultSubstitute(arg0, arg1, arg2)
}

fn C.XftDrawCreate(arg0 &vx11.Display, arg1 vx11.Drawable, arg2 &vx11.Visual, arg3 vx11.Colormap) &XftDraw

// XftDrawCreate: ownership and return codes follow the C library.
pub fn draw_create(arg0 &vx11.Display, arg1 vx11.Drawable, arg2 &vx11.Visual, arg3 vx11.Colormap) &XftDraw {
	return C.XftDrawCreate(arg0, arg1, arg2, arg3)
}

fn C.XftDrawCreateBitmap(arg0 &vx11.Display, arg1 vx11.Pixmap) &XftDraw

// XftDrawCreateBitmap: ownership and return codes follow the C library.
pub fn draw_create_bitmap(arg0 &vx11.Display, arg1 vx11.Pixmap) &XftDraw {
	return C.XftDrawCreateBitmap(arg0, arg1)
}

fn C.XftDrawCreateAlpha(arg0 &vx11.Display, arg1 vx11.Pixmap, arg2 i32) &XftDraw

// XftDrawCreateAlpha: ownership and return codes follow the C library.
pub fn draw_create_alpha(arg0 &vx11.Display, arg1 vx11.Pixmap, arg2 i32) &XftDraw {
	return C.XftDrawCreateAlpha(arg0, arg1, arg2)
}

fn C.XftDrawChange(arg0 &XftDraw, arg1 vx11.Drawable)

// XftDrawChange: ownership and return codes follow the C library.
pub fn draw_change(arg0 &XftDraw, arg1 vx11.Drawable) {
	C.XftDrawChange(arg0, arg1)
}

fn C.XftDrawDisplay(arg0 &XftDraw) &vx11.Display

// XftDrawDisplay: ownership and return codes follow the C library.
pub fn draw_display(arg0 &XftDraw) &vx11.Display {
	return C.XftDrawDisplay(arg0)
}

fn C.XftDrawDrawable(arg0 &XftDraw) vx11.Drawable

// XftDrawDrawable: ownership and return codes follow the C library.
pub fn draw_drawable(arg0 &XftDraw) vx11.Drawable {
	return C.XftDrawDrawable(arg0)
}

fn C.XftDrawColormap(arg0 &XftDraw) vx11.Colormap

// XftDrawColormap: ownership and return codes follow the C library.
pub fn draw_colormap(arg0 &XftDraw) vx11.Colormap {
	return C.XftDrawColormap(arg0)
}

fn C.XftDrawVisual(arg0 &XftDraw) &vx11.Visual

// XftDrawVisual: ownership and return codes follow the C library.
pub fn draw_visual(arg0 &XftDraw) &vx11.Visual {
	return C.XftDrawVisual(arg0)
}

fn C.XftDrawDestroy(arg0 &XftDraw)

// XftDrawDestroy: ownership and return codes follow the C library.
pub fn draw_destroy(arg0 &XftDraw) {
	C.XftDrawDestroy(arg0)
}

fn C.XftDrawPicture(arg0 &XftDraw) Picture

// XftDrawPicture: ownership and return codes follow the C library.
pub fn draw_picture(arg0 &XftDraw) Picture {
	return C.XftDrawPicture(arg0)
}

fn C.XftDrawSrcPicture(arg0 &XftDraw, arg1 &XftColor) Picture

// XftDrawSrcPicture: ownership and return codes follow the C library.
pub fn draw_src_picture(arg0 &XftDraw, arg1 &XftColor) Picture {
	return C.XftDrawSrcPicture(arg0, arg1)
}

fn C.XftDrawGlyphs(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u32, arg6 i32)

// XftDrawGlyphs: ownership and return codes follow the C library.
pub fn draw_glyphs(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u32, arg6 i32) {
	C.XftDrawGlyphs(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
}

fn C.XftDrawString8(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u8, arg6 i32)

// XftDrawString8: ownership and return codes follow the C library.
pub fn draw_string8(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u8, arg6 i32) {
	C.XftDrawString8(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
}

fn C.XftDrawString16(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u16, arg6 i32)

// XftDrawString16: ownership and return codes follow the C library.
pub fn draw_string16(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u16, arg6 i32) {
	C.XftDrawString16(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
}

fn C.XftDrawString32(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u32, arg6 i32)

// XftDrawString32: ownership and return codes follow the C library.
pub fn draw_string32(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u32, arg6 i32) {
	C.XftDrawString32(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
}

fn C.XftDrawStringUtf8(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u8, arg6 i32)

// XftDrawStringUtf8: ownership and return codes follow the C library.
pub fn draw_string_utf8(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u8, arg6 i32) {
	C.XftDrawStringUtf8(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
}

fn C.XftDrawStringUtf16(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u8, arg6 fontconfig.FcEndian, arg7 i32)

// XftDrawStringUtf16: ownership and return codes follow the C library.
pub fn draw_string_utf16(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 i32, arg4 i32, arg5 &u8, arg6 fontconfig.FcEndian, arg7 i32) {
	C.XftDrawStringUtf16(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
}

fn C.XftDrawCharSpec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 &XftCharSpec, arg4 i32)

// XftDrawCharSpec: ownership and return codes follow the C library.
pub fn draw_char_spec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 &XftCharSpec, arg4 i32) {
	C.XftDrawCharSpec(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftDrawCharFontSpec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftCharFontSpec, arg3 i32)

// XftDrawCharFontSpec: ownership and return codes follow the C library.
pub fn draw_char_font_spec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftCharFontSpec, arg3 i32) {
	C.XftDrawCharFontSpec(arg0, arg1, arg2, arg3)
}

fn C.XftDrawGlyphSpec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 &XftGlyphSpec, arg4 i32)

// XftDrawGlyphSpec: ownership and return codes follow the C library.
pub fn draw_glyph_spec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftFont, arg3 &XftGlyphSpec, arg4 i32) {
	C.XftDrawGlyphSpec(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftDrawGlyphFontSpec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftGlyphFontSpec, arg3 i32)

// XftDrawGlyphFontSpec: ownership and return codes follow the C library.
pub fn draw_glyph_font_spec(arg0 &XftDraw, arg1 &XftColor, arg2 &XftGlyphFontSpec, arg3 i32) {
	C.XftDrawGlyphFontSpec(arg0, arg1, arg2, arg3)
}

fn C.XftDrawRect(arg0 &XftDraw, arg1 &XftColor, arg2 i32, arg3 i32, arg4 u32, arg5 u32)

// XftDrawRect: ownership and return codes follow the C library.
pub fn draw_rect(arg0 &XftDraw, arg1 &XftColor, arg2 i32, arg3 i32, arg4 u32, arg5 u32) {
	C.XftDrawRect(arg0, arg1, arg2, arg3, arg4, arg5)
}

fn C.XftDrawSetClip(arg0 &XftDraw, arg1 vx11.Region) i32

// XftDrawSetClip: ownership and return codes follow the C library.
pub fn draw_set_clip(arg0 &XftDraw, arg1 vx11.Region) i32 {
	return C.XftDrawSetClip(arg0, arg1)
}

fn C.XftDrawSetClipRectangles(arg0 &XftDraw, arg1 i32, arg2 i32, arg3 &vx11.XRectangle, arg4 i32) i32

// XftDrawSetClipRectangles: ownership and return codes follow the C library.
pub fn draw_set_clip_rectangles(arg0 &XftDraw, arg1 i32, arg2 i32, arg3 &vx11.XRectangle, arg4 i32) i32 {
	return C.XftDrawSetClipRectangles(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftDrawSetSubwindowMode(arg0 &XftDraw, arg1 i32)

// XftDrawSetSubwindowMode: ownership and return codes follow the C library.
pub fn draw_set_subwindow_mode(arg0 &XftDraw, arg1 i32) {
	C.XftDrawSetSubwindowMode(arg0, arg1)
}

fn C.XftGlyphExtents(arg0 &vx11.Display, arg1 &XftFont, arg2 &u32, arg3 i32, arg4 &XGlyphInfo)

// XftGlyphExtents: ownership and return codes follow the C library.
pub fn glyph_extents(arg0 &vx11.Display, arg1 &XftFont, arg2 &u32, arg3 i32, arg4 &XGlyphInfo) {
	C.XftGlyphExtents(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftTextExtents8(arg0 &vx11.Display, arg1 &XftFont, arg2 &u8, arg3 i32, arg4 &XGlyphInfo)

// XftTextExtents8: ownership and return codes follow the C library.
pub fn text_extents8(arg0 &vx11.Display, arg1 &XftFont, arg2 &u8, arg3 i32, arg4 &XGlyphInfo) {
	C.XftTextExtents8(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftTextExtents16(arg0 &vx11.Display, arg1 &XftFont, arg2 &u16, arg3 i32, arg4 &XGlyphInfo)

// XftTextExtents16: ownership and return codes follow the C library.
pub fn text_extents16(arg0 &vx11.Display, arg1 &XftFont, arg2 &u16, arg3 i32, arg4 &XGlyphInfo) {
	C.XftTextExtents16(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftTextExtents32(arg0 &vx11.Display, arg1 &XftFont, arg2 &u32, arg3 i32, arg4 &XGlyphInfo)

// XftTextExtents32: ownership and return codes follow the C library.
pub fn text_extents32(arg0 &vx11.Display, arg1 &XftFont, arg2 &u32, arg3 i32, arg4 &XGlyphInfo) {
	C.XftTextExtents32(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftTextExtentsUtf8(arg0 &vx11.Display, arg1 &XftFont, arg2 &u8, arg3 i32, arg4 &XGlyphInfo)

// XftTextExtentsUtf8: ownership and return codes follow the C library.
pub fn text_extents_utf8(arg0 &vx11.Display, arg1 &XftFont, arg2 &u8, arg3 i32, arg4 &XGlyphInfo) {
	C.XftTextExtentsUtf8(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftTextExtentsUtf16(arg0 &vx11.Display, arg1 &XftFont, arg2 &u8, arg3 fontconfig.FcEndian, arg4 i32, arg5 &XGlyphInfo)

// XftTextExtentsUtf16: ownership and return codes follow the C library.
pub fn text_extents_utf16(arg0 &vx11.Display, arg1 &XftFont, arg2 &u8, arg3 fontconfig.FcEndian, arg4 i32, arg5 &XGlyphInfo) {
	C.XftTextExtentsUtf16(arg0, arg1, arg2, arg3, arg4, arg5)
}

fn C.vx11_XftFontMatch(arg0 &vx11.Display, arg1 i32, arg2 &fontconfig.FcPattern, arg3 &fontconfig.FcResult) &fontconfig.FcPattern

// XftFontMatch: ownership and return codes follow the C library.
pub fn font_match(arg0 &vx11.Display, arg1 i32, arg2 &fontconfig.FcPattern, arg3 &fontconfig.FcResult) &fontconfig.FcPattern {
	return C.vx11_XftFontMatch(arg0, arg1, arg2, arg3)
}

fn C.XftFontOpenName(arg0 &vx11.Display, arg1 i32, arg2 &char) &XftFont

// XftFontOpenName: ownership and return codes follow the C library.
pub fn font_open_name(arg0 &vx11.Display, arg1 i32, arg2 &char) &XftFont {
	return C.XftFontOpenName(arg0, arg1, arg2)
}

fn C.XftFontOpenXlfd(arg0 &vx11.Display, arg1 i32, arg2 &char) &XftFont

// XftFontOpenXlfd: ownership and return codes follow the C library.
pub fn font_open_xlfd(arg0 &vx11.Display, arg1 i32, arg2 &char) &XftFont {
	return C.XftFontOpenXlfd(arg0, arg1, arg2)
}

fn C.XftLockFace(arg0 &XftFont) voidptr

// XftLockFace: ownership and return codes follow the C library.
pub fn lock_face(arg0 &XftFont) voidptr {
	return C.XftLockFace(arg0)
}

fn C.XftUnlockFace(arg0 &XftFont)

// XftUnlockFace: ownership and return codes follow the C library.
pub fn unlock_face(arg0 &XftFont) {
	C.XftUnlockFace(arg0)
}

fn C.XftFontInfoCreate(arg0 &vx11.Display, arg1 &fontconfig.FcPattern) &XftFontInfo

// XftFontInfoCreate: ownership and return codes follow the C library.
pub fn font_info_create(arg0 &vx11.Display, arg1 &fontconfig.FcPattern) &XftFontInfo {
	return C.XftFontInfoCreate(arg0, arg1)
}

fn C.XftFontInfoDestroy(arg0 &vx11.Display, arg1 &XftFontInfo)

// XftFontInfoDestroy: ownership and return codes follow the C library.
pub fn font_info_destroy(arg0 &vx11.Display, arg1 &XftFontInfo) {
	C.XftFontInfoDestroy(arg0, arg1)
}

fn C.XftFontInfoHash(arg0 &XftFontInfo) u32

// XftFontInfoHash: ownership and return codes follow the C library.
pub fn font_info_hash(arg0 &XftFontInfo) u32 {
	return C.XftFontInfoHash(arg0)
}

fn C.XftFontInfoEqual(arg0 &XftFontInfo, arg1 &XftFontInfo) i32

// XftFontInfoEqual: ownership and return codes follow the C library.
pub fn font_info_equal(arg0 &XftFontInfo, arg1 &XftFontInfo) i32 {
	return C.XftFontInfoEqual(arg0, arg1)
}

fn C.XftFontOpenInfo(arg0 &vx11.Display, arg1 &fontconfig.FcPattern, arg2 &XftFontInfo) &XftFont

// XftFontOpenInfo: ownership and return codes follow the C library.
pub fn font_open_info(arg0 &vx11.Display, arg1 &fontconfig.FcPattern, arg2 &XftFontInfo) &XftFont {
	return C.XftFontOpenInfo(arg0, arg1, arg2)
}

fn C.XftFontOpenPattern(arg0 &vx11.Display, arg1 &fontconfig.FcPattern) &XftFont

// XftFontOpenPattern: ownership and return codes follow the C library.
pub fn font_open_pattern(arg0 &vx11.Display, arg1 &fontconfig.FcPattern) &XftFont {
	return C.XftFontOpenPattern(arg0, arg1)
}

fn C.XftFontCopy(arg0 &vx11.Display, arg1 &XftFont) &XftFont

// XftFontCopy: ownership and return codes follow the C library.
pub fn font_copy(arg0 &vx11.Display, arg1 &XftFont) &XftFont {
	return C.XftFontCopy(arg0, arg1)
}

fn C.XftFontClose(arg0 &vx11.Display, arg1 &XftFont)

// XftFontClose: ownership and return codes follow the C library.
pub fn font_close(arg0 &vx11.Display, arg1 &XftFont) {
	C.XftFontClose(arg0, arg1)
}

fn C.XftInitFtLibrary() i32

// XftInitFtLibrary: ownership and return codes follow the C library.
pub fn init_ft_library() i32 {
	return C.XftInitFtLibrary()
}

fn C.XftFontLoadGlyphs(arg0 &vx11.Display, arg1 &XftFont, arg2 i32, arg3 &u32, arg4 i32)

// XftFontLoadGlyphs: ownership and return codes follow the C library.
pub fn font_load_glyphs(arg0 &vx11.Display, arg1 &XftFont, arg2 i32, arg3 &u32, arg4 i32) {
	C.XftFontLoadGlyphs(arg0, arg1, arg2, arg3, arg4)
}

fn C.XftFontUnloadGlyphs(arg0 &vx11.Display, arg1 &XftFont, arg2 &u32, arg3 i32)

// XftFontUnloadGlyphs: ownership and return codes follow the C library.
pub fn font_unload_glyphs(arg0 &vx11.Display, arg1 &XftFont, arg2 &u32, arg3 i32) {
	C.XftFontUnloadGlyphs(arg0, arg1, arg2, arg3)
}

fn C.XftFontCheckGlyph(arg0 &vx11.Display, arg1 &XftFont, arg2 i32, arg3 u32, arg4 &u32, arg5 &i32) i32

// XftFontCheckGlyph: ownership and return codes follow the C library.
pub fn font_check_glyph(arg0 &vx11.Display, arg1 &XftFont, arg2 i32, arg3 u32, arg4 &u32, arg5 &i32) i32 {
	return C.XftFontCheckGlyph(arg0, arg1, arg2, arg3, arg4, arg5)
}

fn C.XftCharExists(arg0 &vx11.Display, arg1 &XftFont, arg2 u32) i32

// XftCharExists: ownership and return codes follow the C library.
pub fn char_exists(arg0 &vx11.Display, arg1 &XftFont, arg2 u32) i32 {
	return C.XftCharExists(arg0, arg1, arg2)
}

fn C.XftCharIndex(arg0 &vx11.Display, arg1 &XftFont, arg2 u32) u32

// XftCharIndex: ownership and return codes follow the C library.
pub fn char_index(arg0 &vx11.Display, arg1 &XftFont, arg2 u32) u32 {
	return C.XftCharIndex(arg0, arg1, arg2)
}

fn C.XftInit(arg0 &char) i32

// XftInit: ownership and return codes follow the C library.
pub fn xft_init(arg0 &char) i32 {
	return C.XftInit(arg0)
}

fn C.XftGetVersion() i32

// XftGetVersion: ownership and return codes follow the C library.
pub fn get_version() i32 {
	return C.XftGetVersion()
}

fn C.XftNameParse(arg0 &char) &fontconfig.FcPattern

// XftNameParse: ownership and return codes follow the C library.
pub fn name_parse(arg0 &char) &fontconfig.FcPattern {
	return C.XftNameParse(arg0)
}

fn C.XftNameUnparse(arg0 &fontconfig.FcPattern, arg1 &char, arg2 i32) i32

// XftNameUnparse: ownership and return codes follow the C library.
pub fn name_unparse(arg0 &fontconfig.FcPattern, arg1 &char, arg2 i32) i32 {
	return C.XftNameUnparse(arg0, arg1, arg2)
}

fn C.XftGlyphRender(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u32, arg10 i32)

// XftGlyphRender: ownership and return codes follow the C library.
pub fn glyph_render(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u32, arg10 i32) {
	C.XftGlyphRender(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftGlyphSpecRender(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 &XftGlyphSpec, arg8 i32)

// XftGlyphSpecRender: ownership and return codes follow the C library.
pub fn glyph_spec_render(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 &XftGlyphSpec, arg8 i32) {
	C.XftGlyphSpecRender(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
}

fn C.XftCharSpecRender(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 &XftCharSpec, arg8 i32)

// XftCharSpecRender: ownership and return codes follow the C library.
pub fn char_spec_render(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 &XftCharSpec, arg8 i32) {
	C.XftCharSpecRender(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
}

fn C.XftGlyphFontSpecRender(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 Picture, arg4 i32, arg5 i32, arg6 &XftGlyphFontSpec, arg7 i32)

// XftGlyphFontSpecRender: ownership and return codes follow the C library.
pub fn glyph_font_spec_render(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 Picture, arg4 i32, arg5 i32, arg6 &XftGlyphFontSpec, arg7 i32) {
	C.XftGlyphFontSpecRender(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
}

fn C.XftCharFontSpecRender(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 Picture, arg4 i32, arg5 i32, arg6 &XftCharFontSpec, arg7 i32)

// XftCharFontSpecRender: ownership and return codes follow the C library.
pub fn char_font_spec_render(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 Picture, arg4 i32, arg5 i32, arg6 &XftCharFontSpec, arg7 i32) {
	C.XftCharFontSpecRender(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
}

fn C.XftTextRender8(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32)

// XftTextRender8: ownership and return codes follow the C library.
pub fn text_render8(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32) {
	C.XftTextRender8(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRender16(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u16, arg10 i32)

// XftTextRender16: ownership and return codes follow the C library.
pub fn text_render16(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u16, arg10 i32) {
	C.XftTextRender16(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRender16BE(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32)

// XftTextRender16BE: ownership and return codes follow the C library.
pub fn text_render16be(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32) {
	C.XftTextRender16BE(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRender16LE(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32)

// XftTextRender16LE: ownership and return codes follow the C library.
pub fn text_render16le(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32) {
	C.XftTextRender16LE(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRender32(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u32, arg10 i32)

// XftTextRender32: ownership and return codes follow the C library.
pub fn text_render32(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u32, arg10 i32) {
	C.XftTextRender32(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRender32BE(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32)

// XftTextRender32BE: ownership and return codes follow the C library.
pub fn text_render32be(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32) {
	C.XftTextRender32BE(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRender32LE(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32)

// XftTextRender32LE: ownership and return codes follow the C library.
pub fn text_render32le(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32) {
	C.XftTextRender32LE(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRenderUtf8(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32)

// XftTextRenderUtf8: ownership and return codes follow the C library.
pub fn text_render_utf8(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 i32) {
	C.XftTextRenderUtf8(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
}

fn C.XftTextRenderUtf16(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 fontconfig.FcEndian, arg11 i32)

// XftTextRenderUtf16: ownership and return codes follow the C library.
pub fn text_render_utf16(arg0 &vx11.Display, arg1 i32, arg2 Picture, arg3 &XftFont, arg4 Picture, arg5 i32, arg6 i32, arg7 i32, arg8 i32, arg9 &u8, arg10 fontconfig.FcEndian, arg11 i32) {
	C.XftTextRenderUtf16(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
}

fn C.XftXlfdParse(arg0 &char, arg1 i32, arg2 i32) &fontconfig.FcPattern

// XftXlfdParse: ownership and return codes follow the C library.
pub fn xlfd_parse(arg0 &char, arg1 i32, arg2 i32) &fontconfig.FcPattern {
	return C.XftXlfdParse(arg0, arg1, arg2)
}
