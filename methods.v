// Generated from the installed X11 headers.
module vx11

// XLoadQueryFont, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) load_query_font(name string) !&XFontStruct {
	if name.contains('\x00') { return error('name contains NUL') }
	return load_query_font(c.raw()!, &char(name.str))
}

// XQueryFont, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_font(font_id XID) !&XFontStruct {
	return query_font(c.raw()!, font_id)
}

// XGetMotionEvents, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_motion_events(w Window, start Time, stop Time, nevents_return &i32) !&XTimeCoord {
	return get_motion_events(c.raw()!, w, start, stop, nevents_return)
}

// XGetModifierMapping, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_modifier_mapping() !&XModifierKeymap {
	return get_modifier_mapping(c.raw()!)
}

// XCreateImage, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_image(visual &Visual, depth u32, format i32, offset i32, data &char, width u32, height u32, bitmap_pad i32, bytes_per_line i32) !&XImage {
	return create_image(c.raw()!, visual, depth, format, offset, data, width, height, bitmap_pad, bytes_per_line)
}

// XGetImage, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_image(d Drawable, x i32, y i32, width u32, height u32, plane_mask CULong, format i32) !&XImage {
	return get_image(c.raw()!, d, x, y, width, height, plane_mask, format)
}

// XGetSubImage, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_sub_image(d Drawable, x i32, y i32, width u32, height u32, plane_mask CULong, format i32, dest_image &XImage, dest_x i32, dest_y i32) !&XImage {
	return get_sub_image(c.raw()!, d, x, y, width, height, plane_mask, format, dest_image, dest_x, dest_y)
}

// XFetchBytes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fetch_bytes(nbytes_return &i32) !&char {
	return fetch_bytes(c.raw()!, nbytes_return)
}

// XFetchBuffer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fetch_buffer(nbytes_return &i32, buffer i32) !&char {
	return fetch_buffer(c.raw()!, nbytes_return, buffer)
}

// XGetAtomName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_atom_name(atom Atom) !&char {
	return get_atom_name(c.raw()!, atom)
}

// XGetAtomNames, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_atom_names(atoms &Atom, count i32, names_return &&char) !i32 {
	return get_atom_names(c.raw()!, atoms, count, names_return)
}

// XGetDefault, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_default(program string, option string) !&char {
	if program.contains('\x00') { return error('program contains NUL') }
	if option.contains('\x00') { return error('option contains NUL') }
	return get_default(c.raw()!, &char(program.str), &char(option.str))
}

// XInternAtom, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) intern_atom(atom_name string, only_if_exists i32) !Atom {
	if atom_name.contains('\x00') { return error('atom_name contains NUL') }
	return intern_atom(c.raw()!, &char(atom_name.str), only_if_exists)
}

// XInternAtoms, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) intern_atoms(names &&char, count i32, only_if_exists i32, atoms_return &Atom) !i32 {
	return intern_atoms(c.raw()!, names, count, only_if_exists, atoms_return)
}

// XCopyColormapAndFree, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) copy_colormap_and_free(colormap Colormap) !Colormap {
	return copy_colormap_and_free(c.raw()!, colormap)
}

// XCreateColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_colormap(w Window, visual &Visual, alloc i32) !Colormap {
	return create_colormap(c.raw()!, w, visual, alloc)
}

// XCreatePixmapCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_pixmap_cursor(source Pixmap, mask Pixmap, foreground_color &XColor, background_color &XColor, x u32, y u32) !Cursor {
	return create_pixmap_cursor(c.raw()!, source, mask, foreground_color, background_color, x, y)
}

// XCreateGlyphCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_glyph_cursor(source_font Font, mask_font Font, source_char u32, mask_char u32, foreground_color &XColor, background_color &XColor) !Cursor {
	return create_glyph_cursor(c.raw()!, source_font, mask_font, source_char, mask_char, foreground_color, background_color)
}

// XCreateFontCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_font_cursor(shape u32) !Cursor {
	return create_font_cursor(c.raw()!, shape)
}

// XLoadFont, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) load_font(name string) !Font {
	if name.contains('\x00') { return error('name contains NUL') }
	return load_font(c.raw()!, &char(name.str))
}

// XCreateGC, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_gc(d Drawable, valuemask CULong, values &XGCValues) !GC {
	return create_gc(c.raw()!, d, valuemask, values)
}

// XFlushGC, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) flush_gc(gc GC) ! {
	flush_gc(c.raw()!, gc)
}

// XCreatePixmap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_pixmap(d Drawable, width u32, height u32, depth u32) !Pixmap {
	return create_pixmap(c.raw()!, d, width, height, depth)
}

// XCreateBitmapFromData, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_bitmap_from_data(d Drawable, data string, width u32, height u32) !Pixmap {
	if data.contains('\x00') { return error('data contains NUL') }
	return create_bitmap_from_data(c.raw()!, d, &char(data.str), width, height)
}

// XCreatePixmapFromBitmapData, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_pixmap_from_bitmap_data(d Drawable, data &char, width u32, height u32, fg CULong, bg CULong, depth u32) !Pixmap {
	return create_pixmap_from_bitmap_data(c.raw()!, d, data, width, height, fg, bg, depth)
}

// XCreateSimpleWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_simple_window(parent Window, x i32, y i32, width u32, height u32, border_width u32, border CULong, background CULong) !Window {
	return create_simple_window(c.raw()!, parent, x, y, width, height, border_width, border, background)
}

// XGetSelectionOwner, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_selection_owner(selection Atom) !Window {
	return get_selection_owner(c.raw()!, selection)
}

// XCreateWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_window(parent Window, x i32, y i32, width u32, height u32, border_width u32, depth i32, class u32, visual &Visual, valuemask CULong, attributes &XSetWindowAttributes) !Window {
	return create_window(c.raw()!, parent, x, y, width, height, border_width, depth, class, visual, valuemask, attributes)
}

// XListInstalledColormaps, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_installed_colormaps(w Window, num_return &i32) !&Colormap {
	return list_installed_colormaps(c.raw()!, w, num_return)
}

// XListFonts, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_fonts(pattern string, maxnames i32, actual_count_return &i32) !&&char {
	if pattern.contains('\x00') { return error('pattern contains NUL') }
	return list_fonts(c.raw()!, &char(pattern.str), maxnames, actual_count_return)
}

// XListFontsWithInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_fonts_with_info(pattern string, maxnames i32, count_return &i32, info_return &&XFontStruct) !&&char {
	if pattern.contains('\x00') { return error('pattern contains NUL') }
	return list_fonts_with_info(c.raw()!, &char(pattern.str), maxnames, count_return, info_return)
}

// XGetFontPath, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_font_path(npaths_return &i32) !&&char {
	return get_font_path(c.raw()!, npaths_return)
}

// XListExtensions, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_extensions(nextensions_return &i32) !&&char {
	return list_extensions(c.raw()!, nextensions_return)
}

// XListProperties, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_properties(w Window, num_prop_return &i32) !&Atom {
	return list_properties(c.raw()!, w, num_prop_return)
}

// XListHosts, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_hosts(nhosts_return &i32, state_return &i32) !&XHostAddress {
	return list_hosts(c.raw()!, nhosts_return, state_return)
}

// XKeycodeToKeysym, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) keycode_to_keysym(keycode KeyCode, index i32) !KeySym {
	return keycode_to_keysym(c.raw()!, keycode, index)
}

// XGetKeyboardMapping, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_keyboard_mapping(first_keycode KeyCode, keycode_count i32, keysyms_per_keycode_return &i32) !&KeySym {
	return get_keyboard_mapping(c.raw()!, first_keycode, keycode_count, keysyms_per_keycode_return)
}

// XMaxRequestSize, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) max_request_size() !CLong {
	return max_request_size(c.raw()!)
}

// XExtendedMaxRequestSize, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) extended_max_request_size() !CLong {
	return extended_max_request_size(c.raw()!)
}

// XResourceManagerString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) resource_manager_string() !&char {
	return resource_manager_string(c.raw()!)
}

// XDisplayMotionBufferSize, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_motion_buffer_size() !CULong {
	return display_motion_buffer_size(c.raw()!)
}

// XLockDisplay, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) lock_display() ! {
	lock_display(c.raw()!)
}

// XUnlockDisplay, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) unlock_display() ! {
	unlock_display(c.raw()!)
}

// XInitExtension, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) init_extension(name string) !&XExtCodes {
	if name.contains('\x00') { return error('name contains NUL') }
	return init_extension(c.raw()!, &char(name.str))
}

// XAddExtension, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) add_extension() !&XExtCodes {
	return add_extension(c.raw()!)
}

// XRootWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) root_window(screen_number i32) !Window {
	return root_window(c.raw()!, screen_number)
}

// XDefaultRootWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) default_root_window() !Window {
	return default_root_window(c.raw()!)
}

// XDefaultVisual, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) default_visual(screen_number i32) !&Visual {
	return default_visual(c.raw()!, screen_number)
}

// XDefaultGC, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) default_gc(screen_number i32) !GC {
	return default_gc(c.raw()!, screen_number)
}

// XNextRequest, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) next_request() !CULong {
	return next_request(c.raw()!)
}

// XLastKnownRequestProcessed, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) last_known_request_processed() !CULong {
	return last_known_request_processed(c.raw()!)
}

// XServerVendor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) server_vendor() !&char {
	return server_vendor(c.raw()!)
}

// XDisplayString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_string() !&char {
	return display_string(c.raw()!)
}

// XDefaultColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) default_colormap(screen_number i32) !Colormap {
	return default_colormap(c.raw()!, screen_number)
}

// XScreenOfDisplay, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) screen_of_display(screen_number i32) !&Screen {
	return screen_of_display(c.raw()!, screen_number)
}

// XDefaultScreenOfDisplay, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) default_screen_of_display() !&Screen {
	return default_screen_of_display(c.raw()!)
}

// XSetIOErrorExitHandler, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_io_error_exit_handler(display XIOErrorExitHandler, user_data voidptr) ! {
	set_io_error_exit_handler(c.raw()!, display, user_data)
}

// XListPixmapFormats, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_pixmap_formats(count_return &i32) !&XPixmapFormatValues {
	return list_pixmap_formats(c.raw()!, count_return)
}

// XListDepths, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) list_depths(screen_number i32, count_return &i32) !&i32 {
	return list_depths(c.raw()!, screen_number, count_return)
}

// XReconfigureWMWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) reconfigure_wm_window(w Window, screen_number i32, mask u32, changes &XWindowChanges) !i32 {
	return reconfigure_wm_window(c.raw()!, w, screen_number, mask, changes)
}

// XGetWMProtocols, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_protocols(w Window, protocols_return &&Atom, count_return &i32) !i32 {
	return get_wm_protocols(c.raw()!, w, protocols_return, count_return)
}

// XSetWMProtocols, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_protocols(w Window, protocols &Atom, count i32) !i32 {
	return set_wm_protocols(c.raw()!, w, protocols, count)
}

// XIconifyWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) iconify_window(w Window, screen_number i32) !i32 {
	return iconify_window(c.raw()!, w, screen_number)
}

// XWithdrawWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) withdraw_window(w Window, screen_number i32) !i32 {
	return withdraw_window(c.raw()!, w, screen_number)
}

// XGetCommand, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_command(w Window, argv_return &&&char, argc_return &i32) !i32 {
	return get_command(c.raw()!, w, argv_return, argc_return)
}

// XGetWMColormapWindows, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_colormap_windows(w Window, windows_return &&Window, count_return &i32) !i32 {
	return get_wm_colormap_windows(c.raw()!, w, windows_return, count_return)
}

// XSetWMColormapWindows, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_colormap_windows(w Window, colormap_windows &Window, count i32) !i32 {
	return set_wm_colormap_windows(c.raw()!, w, colormap_windows, count)
}

// XSetTransientForHint, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_transient_for_hint(w Window, prop_window Window) !i32 {
	return set_transient_for_hint(c.raw()!, w, prop_window)
}

// XActivateScreenSaver, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) activate_screen_saver() !i32 {
	return activate_screen_saver(c.raw()!)
}

// XAddHost, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) add_host(host &XHostAddress) !i32 {
	return add_host(c.raw()!, host)
}

// XAddHosts, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) add_hosts(hosts &XHostAddress, num_hosts i32) !i32 {
	return add_hosts(c.raw()!, hosts, num_hosts)
}

// XAddToSaveSet, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) add_to_save_set(w Window) !i32 {
	return add_to_save_set(c.raw()!, w)
}

// XAllocColor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) alloc_color(colormap Colormap, screen_in_out &XColor) !i32 {
	return alloc_color(c.raw()!, colormap, screen_in_out)
}

// XAllocColorCells, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) alloc_color_cells(colormap Colormap, contig i32, plane_masks_return &CULong, nplanes u32, pixels_return &CULong, npixels u32) !i32 {
	return alloc_color_cells(c.raw()!, colormap, contig, plane_masks_return, nplanes, pixels_return, npixels)
}

// XAllocColorPlanes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) alloc_color_planes(colormap Colormap, contig i32, pixels_return &CULong, ncolors i32, nreds i32, ngreens i32, nblues i32, rmask_return &CULong, gmask_return &CULong, bmask_return &CULong) !i32 {
	return alloc_color_planes(c.raw()!, colormap, contig, pixels_return, ncolors, nreds, ngreens, nblues, rmask_return, gmask_return, bmask_return)
}

// XAllocNamedColor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) alloc_named_color(colormap Colormap, color_name string, screen_def_return &XColor, exact_def_return &XColor) !i32 {
	if color_name.contains('\x00') { return error('color_name contains NUL') }
	return alloc_named_color(c.raw()!, colormap, &char(color_name.str), screen_def_return, exact_def_return)
}

// XAllowEvents, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) allow_events(event_mode i32, time Time) !i32 {
	return allow_events(c.raw()!, event_mode, time)
}

// XAutoRepeatOff, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) auto_repeat_off() !i32 {
	return auto_repeat_off(c.raw()!)
}

// XAutoRepeatOn, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) auto_repeat_on() !i32 {
	return auto_repeat_on(c.raw()!)
}

// XBell, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) bell(percent i32) !i32 {
	return bell(c.raw()!, percent)
}

// XBitmapBitOrder, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) bitmap_bit_order() !i32 {
	return bitmap_bit_order(c.raw()!)
}

// XBitmapPad, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) bitmap_pad() !i32 {
	return bitmap_pad(c.raw()!)
}

// XBitmapUnit, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) bitmap_unit() !i32 {
	return bitmap_unit(c.raw()!)
}

// XChangeActivePointerGrab, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_active_pointer_grab(event_mask u32, cursor Cursor, time Time) !i32 {
	return change_active_pointer_grab(c.raw()!, event_mask, cursor, time)
}

// XChangeGC, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_gc(gc GC, valuemask CULong, values &XGCValues) !i32 {
	return change_gc(c.raw()!, gc, valuemask, values)
}

// XChangeKeyboardControl, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_keyboard_control(value_mask CULong, values &XKeyboardControl) !i32 {
	return change_keyboard_control(c.raw()!, value_mask, values)
}

// XChangeKeyboardMapping, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_keyboard_mapping(first_keycode i32, keysyms_per_keycode i32, keysyms &KeySym, num_codes i32) !i32 {
	return change_keyboard_mapping(c.raw()!, first_keycode, keysyms_per_keycode, keysyms, num_codes)
}

// XChangePointerControl, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_pointer_control(do_accel i32, do_threshold i32, accel_numerator i32, accel_denominator i32, threshold i32) !i32 {
	return change_pointer_control(c.raw()!, do_accel, do_threshold, accel_numerator, accel_denominator, threshold)
}

// XChangeProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_property(w Window, property Atom, @type Atom, format i32, mode i32, data &u8, nelements i32) !i32 {
	return change_property(c.raw()!, w, property, @type, format, mode, data, nelements)
}

// XChangeSaveSet, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_save_set(w Window, change_mode i32) !i32 {
	return change_save_set(c.raw()!, w, change_mode)
}

// XChangeWindowAttributes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) change_window_attributes(w Window, valuemask CULong, attributes &XSetWindowAttributes) !i32 {
	return change_window_attributes(c.raw()!, w, valuemask, attributes)
}

// XCheckIfEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) check_if_event(event_return &XEvent, arg2 fn (&Display, &XEvent, XPointer) i32, arg XPointer) !i32 {
	return check_if_event(c.raw()!, event_return, arg2, arg)
}

// XCheckMaskEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) check_mask_event(event_mask CLong, event_return &XEvent) !i32 {
	return check_mask_event(c.raw()!, event_mask, event_return)
}

// XCheckTypedEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) check_typed_event(event_type i32, event_return &XEvent) !i32 {
	return check_typed_event(c.raw()!, event_type, event_return)
}

// XCheckTypedWindowEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) check_typed_window_event(w Window, event_type i32, event_return &XEvent) !i32 {
	return check_typed_window_event(c.raw()!, w, event_type, event_return)
}

// XCheckWindowEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) check_window_event(w Window, event_mask CLong, event_return &XEvent) !i32 {
	return check_window_event(c.raw()!, w, event_mask, event_return)
}

// XCirculateSubwindows, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) circulate_subwindows(w Window, direction i32) !i32 {
	return circulate_subwindows(c.raw()!, w, direction)
}

// XCirculateSubwindowsDown, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) circulate_subwindows_down(w Window) !i32 {
	return circulate_subwindows_down(c.raw()!, w)
}

// XCirculateSubwindowsUp, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) circulate_subwindows_up(w Window) !i32 {
	return circulate_subwindows_up(c.raw()!, w)
}

// XClearArea, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) clear_area(w Window, x i32, y i32, width u32, height u32, exposures i32) !i32 {
	return clear_area(c.raw()!, w, x, y, width, height, exposures)
}

// XClearWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) clear_window(w Window) !i32 {
	return clear_window(c.raw()!, w)
}

// XConfigureWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) configure_window(w Window, value_mask u32, values &XWindowChanges) !i32 {
	return configure_window(c.raw()!, w, value_mask, values)
}

// XConnectionNumber, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) connection_number() !i32 {
	return connection_number(c.raw()!)
}

// XConvertSelection, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) convert_selection(selection Atom, target Atom, property Atom, requestor Window, time Time) !i32 {
	return convert_selection(c.raw()!, selection, target, property, requestor, time)
}

// XCopyArea, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) copy_area(src Drawable, dest Drawable, gc GC, src_x i32, src_y i32, width u32, height u32, dest_x i32, dest_y i32) !i32 {
	return copy_area(c.raw()!, src, dest, gc, src_x, src_y, width, height, dest_x, dest_y)
}

// XCopyGC, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) copy_gc(src GC, valuemask CULong, dest GC) !i32 {
	return copy_gc(c.raw()!, src, valuemask, dest)
}

// XCopyPlane, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) copy_plane(src Drawable, dest Drawable, gc GC, src_x i32, src_y i32, width u32, height u32, dest_x i32, dest_y i32, plane CULong) !i32 {
	return copy_plane(c.raw()!, src, dest, gc, src_x, src_y, width, height, dest_x, dest_y, plane)
}

// XDefaultDepth, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) default_depth(screen_number i32) !i32 {
	return default_depth(c.raw()!, screen_number)
}

// XDefaultScreen, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) default_screen() !i32 {
	return default_screen(c.raw()!)
}

// XDefineCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) define_cursor(w Window, cursor Cursor) !i32 {
	return define_cursor(c.raw()!, w, cursor)
}

// XDeleteProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) delete_property(w Window, property Atom) !i32 {
	return delete_property(c.raw()!, w, property)
}

// XDestroyWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) destroy_window(w Window) !i32 {
	return destroy_window(c.raw()!, w)
}

// XDestroySubwindows, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) destroy_subwindows(w Window) !i32 {
	return destroy_subwindows(c.raw()!, w)
}

// XDisableAccessControl, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) disable_access_control() !i32 {
	return disable_access_control(c.raw()!)
}

// XDisplayCells, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_cells(screen_number i32) !i32 {
	return display_cells(c.raw()!, screen_number)
}

// XDisplayHeight, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_height(screen_number i32) !i32 {
	return display_height(c.raw()!, screen_number)
}

// XDisplayHeightMM, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_height_mm(screen_number i32) !i32 {
	return display_height_mm(c.raw()!, screen_number)
}

// XDisplayKeycodes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_keycodes(min_keycodes_return &i32, max_keycodes_return &i32) !i32 {
	return display_keycodes(c.raw()!, min_keycodes_return, max_keycodes_return)
}

// XDisplayPlanes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_planes(screen_number i32) !i32 {
	return display_planes(c.raw()!, screen_number)
}

// XDisplayWidth, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_width(screen_number i32) !i32 {
	return display_width(c.raw()!, screen_number)
}

// XDisplayWidthMM, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) display_width_mm(screen_number i32) !i32 {
	return display_width_mm(c.raw()!, screen_number)
}

// XDrawArc, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_arc(d Drawable, gc GC, x i32, y i32, width u32, height u32, angle1 i32, angle2 i32) !i32 {
	return draw_arc(c.raw()!, d, gc, x, y, width, height, angle1, angle2)
}

// XDrawArcs, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_arcs(d Drawable, gc GC, arcs &XArc, narcs i32) !i32 {
	return draw_arcs(c.raw()!, d, gc, arcs, narcs)
}

// XDrawImageString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_image_string(d Drawable, gc GC, x i32, y i32, string_arg string, length i32) !i32 {
	if string_arg.contains('\x00') { return error('string_arg contains NUL') }
	return draw_image_string(c.raw()!, d, gc, x, y, &char(string_arg.str), length)
}

// XDrawImageString16, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_image_string16(d Drawable, gc GC, x i32, y i32, string_arg &XChar2b, length i32) !i32 {
	return draw_image_string16(c.raw()!, d, gc, x, y, string_arg, length)
}

// XDrawLine, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_line(d Drawable, gc GC, x1 i32, y1 i32, x2 i32, y2 i32) !i32 {
	return draw_line(c.raw()!, d, gc, x1, y1, x2, y2)
}

// XDrawLines, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_lines(d Drawable, gc GC, points &XPoint, npoints i32, mode i32) !i32 {
	return draw_lines(c.raw()!, d, gc, points, npoints, mode)
}

// XDrawPoint, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_point(d Drawable, gc GC, x i32, y i32) !i32 {
	return draw_point(c.raw()!, d, gc, x, y)
}

// XDrawPoints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_points(d Drawable, gc GC, points &XPoint, npoints i32, mode i32) !i32 {
	return draw_points(c.raw()!, d, gc, points, npoints, mode)
}

// XDrawRectangle, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_rectangle(d Drawable, gc GC, x i32, y i32, width u32, height u32) !i32 {
	return draw_rectangle(c.raw()!, d, gc, x, y, width, height)
}

// XDrawRectangles, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_rectangles(d Drawable, gc GC, rectangles &XRectangle, nrectangles i32) !i32 {
	return draw_rectangles(c.raw()!, d, gc, rectangles, nrectangles)
}

// XDrawSegments, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_segments(d Drawable, gc GC, segments &XSegment, nsegments i32) !i32 {
	return draw_segments(c.raw()!, d, gc, segments, nsegments)
}

// XDrawString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_string(d Drawable, gc GC, x i32, y i32, string_arg string, length i32) !i32 {
	if string_arg.contains('\x00') { return error('string_arg contains NUL') }
	return draw_string(c.raw()!, d, gc, x, y, &char(string_arg.str), length)
}

// XDrawString16, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_string16(d Drawable, gc GC, x i32, y i32, string_arg &XChar2b, length i32) !i32 {
	return draw_string16(c.raw()!, d, gc, x, y, string_arg, length)
}

// XDrawText, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_text(d Drawable, gc GC, x i32, y i32, items &XTextItem, nitems i32) !i32 {
	return draw_text(c.raw()!, d, gc, x, y, items, nitems)
}

// XDrawText16, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) draw_text16(d Drawable, gc GC, x i32, y i32, items &XTextItem16, nitems i32) !i32 {
	return draw_text16(c.raw()!, d, gc, x, y, items, nitems)
}

// XEnableAccessControl, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) enable_access_control() !i32 {
	return enable_access_control(c.raw()!)
}

// XEventsQueued, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) events_queued(mode i32) !i32 {
	return events_queued(c.raw()!, mode)
}

// XFetchName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fetch_name(w Window, window_name_return &&char) !i32 {
	return fetch_name(c.raw()!, w, window_name_return)
}

// XFillArc, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fill_arc(d Drawable, gc GC, x i32, y i32, width u32, height u32, angle1 i32, angle2 i32) !i32 {
	return fill_arc(c.raw()!, d, gc, x, y, width, height, angle1, angle2)
}

// XFillArcs, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fill_arcs(d Drawable, gc GC, arcs &XArc, narcs i32) !i32 {
	return fill_arcs(c.raw()!, d, gc, arcs, narcs)
}

// XFillPolygon, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fill_polygon(d Drawable, gc GC, points &XPoint, npoints i32, shape i32, mode i32) !i32 {
	return fill_polygon(c.raw()!, d, gc, points, npoints, shape, mode)
}

// XFillRectangle, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fill_rectangle(d Drawable, gc GC, x i32, y i32, width u32, height u32) !i32 {
	return fill_rectangle(c.raw()!, d, gc, x, y, width, height)
}

// XFillRectangles, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) fill_rectangles(d Drawable, gc GC, rectangles &XRectangle, nrectangles i32) !i32 {
	return fill_rectangles(c.raw()!, d, gc, rectangles, nrectangles)
}

// XForceScreenSaver, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) force_screen_saver(mode i32) !i32 {
	return force_screen_saver(c.raw()!, mode)
}

// XFreeColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_colormap(colormap Colormap) !i32 {
	return free_colormap(c.raw()!, colormap)
}

// XFreeColors, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_colors(colormap Colormap, pixels &CULong, npixels i32, planes CULong) !i32 {
	return free_colors(c.raw()!, colormap, pixels, npixels, planes)
}

// XFreeCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_cursor(cursor Cursor) !i32 {
	return free_cursor(c.raw()!, cursor)
}

// XFreeFont, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_font(font_struct &XFontStruct) !i32 {
	return free_font(c.raw()!, font_struct)
}

// XFreeGC, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_gc(gc GC) !i32 {
	return free_gc(c.raw()!, gc)
}

// XFreePixmap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_pixmap(pixmap Pixmap) !i32 {
	return free_pixmap(c.raw()!, pixmap)
}

// XGeometry, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) geometry(screen i32, position string, default_position string, bwidth u32, fwidth u32, fheight u32, xadder i32, yadder i32, x_return &i32, y_return &i32, width_return &i32, height_return &i32) !i32 {
	if position.contains('\x00') { return error('position contains NUL') }
	if default_position.contains('\x00') { return error('default_position contains NUL') }
	return geometry(c.raw()!, screen, &char(position.str), &char(default_position.str), bwidth, fwidth, fheight, xadder, yadder, x_return, y_return, width_return, height_return)
}

// XGetErrorDatabaseText, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_error_database_text(name string, message string, default_string string, buffer_return &char, length i32) !i32 {
	if name.contains('\x00') { return error('name contains NUL') }
	if message.contains('\x00') { return error('message contains NUL') }
	if default_string.contains('\x00') { return error('default_string contains NUL') }
	return get_error_database_text(c.raw()!, &char(name.str), &char(message.str), &char(default_string.str), buffer_return, length)
}

// XGetErrorText, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_error_text(code i32, buffer_return &char, length i32) !i32 {
	return get_error_text(c.raw()!, code, buffer_return, length)
}

// XGetGCValues, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_gc_values(gc GC, valuemask CULong, values_return &XGCValues) !i32 {
	return get_gc_values(c.raw()!, gc, valuemask, values_return)
}

// XGetGeometry, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_geometry(d Drawable, root_return &Window, x_return &i32, y_return &i32, width_return &u32, height_return &u32, border_width_return &u32, depth_return &u32) !i32 {
	return get_geometry(c.raw()!, d, root_return, x_return, y_return, width_return, height_return, border_width_return, depth_return)
}

// XGetIconName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_icon_name(w Window, icon_name_return &&char) !i32 {
	return get_icon_name(c.raw()!, w, icon_name_return)
}

// XGetInputFocus, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_input_focus(focus_return &Window, revert_to_return &i32) !i32 {
	return get_input_focus(c.raw()!, focus_return, revert_to_return)
}

// XGetKeyboardControl, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_keyboard_control(values_return &XKeyboardState) !i32 {
	return get_keyboard_control(c.raw()!, values_return)
}

// XGetPointerControl, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_pointer_control(accel_numerator_return &i32, accel_denominator_return &i32, threshold_return &i32) !i32 {
	return get_pointer_control(c.raw()!, accel_numerator_return, accel_denominator_return, threshold_return)
}

// XGetPointerMapping, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_pointer_mapping(map_return &u8, nmap i32) !i32 {
	return get_pointer_mapping(c.raw()!, map_return, nmap)
}

// XGetScreenSaver, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_screen_saver(timeout_return &i32, interval_return &i32, prefer_blanking_return &i32, allow_exposures_return &i32) !i32 {
	return get_screen_saver(c.raw()!, timeout_return, interval_return, prefer_blanking_return, allow_exposures_return)
}

// XGetTransientForHint, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_transient_for_hint(w Window, prop_window_return &Window) !i32 {
	return get_transient_for_hint(c.raw()!, w, prop_window_return)
}

// XGetWindowProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_window_property(w Window, property Atom, long_offset CLong, long_length CLong, delete i32, req_type Atom, actual_type_return &Atom, actual_format_return &i32, nitems_return &CULong, bytes_after_return &CULong, prop_return &&u8) !i32 {
	return get_window_property(c.raw()!, w, property, long_offset, long_length, delete, req_type, actual_type_return, actual_format_return, nitems_return, bytes_after_return, prop_return)
}

// XGetWindowAttributes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_window_attributes(w Window, window_attributes_return &XWindowAttributes) !i32 {
	return get_window_attributes(c.raw()!, w, window_attributes_return)
}

// XGrabButton, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) grab_button(button u32, modifiers u32, grab_window Window, owner_events i32, event_mask u32, pointer_mode i32, keyboard_mode i32, confine_to Window, cursor Cursor) !i32 {
	return grab_button(c.raw()!, button, modifiers, grab_window, owner_events, event_mask, pointer_mode, keyboard_mode, confine_to, cursor)
}

// XGrabKey, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) grab_key(keycode i32, modifiers u32, grab_window Window, owner_events i32, pointer_mode i32, keyboard_mode i32) !i32 {
	return grab_key(c.raw()!, keycode, modifiers, grab_window, owner_events, pointer_mode, keyboard_mode)
}

// XGrabKeyboard, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) grab_keyboard(grab_window Window, owner_events i32, pointer_mode i32, keyboard_mode i32, time Time) !i32 {
	return grab_keyboard(c.raw()!, grab_window, owner_events, pointer_mode, keyboard_mode, time)
}

// XGrabPointer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) grab_pointer(grab_window Window, owner_events i32, event_mask u32, pointer_mode i32, keyboard_mode i32, confine_to Window, cursor Cursor, time Time) !i32 {
	return grab_pointer(c.raw()!, grab_window, owner_events, event_mask, pointer_mode, keyboard_mode, confine_to, cursor, time)
}

// XGrabServer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) grab_server() !i32 {
	return grab_server(c.raw()!)
}

// XIfEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) if_event(event_return &XEvent, arg2 fn (&Display, &XEvent, XPointer) i32, arg XPointer) !i32 {
	return if_event(c.raw()!, event_return, arg2, arg)
}

// XImageByteOrder, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) image_byte_order() !i32 {
	return image_byte_order(c.raw()!)
}

// XInstallColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) install_colormap(colormap Colormap) !i32 {
	return install_colormap(c.raw()!, colormap)
}

// XKeysymToKeycode, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) keysym_to_keycode(keysym KeySym) !KeyCode {
	return keysym_to_keycode(c.raw()!, keysym)
}

// XKillClient, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) kill_client(resource XID) !i32 {
	return kill_client(c.raw()!, resource)
}

// XLookupColor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) lookup_color(colormap Colormap, color_name string, exact_def_return &XColor, screen_def_return &XColor) !i32 {
	if color_name.contains('\x00') { return error('color_name contains NUL') }
	return lookup_color(c.raw()!, colormap, &char(color_name.str), exact_def_return, screen_def_return)
}

// XLowerWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) lower_window(w Window) !i32 {
	return lower_window(c.raw()!, w)
}

// XMapRaised, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) map_raised(w Window) !i32 {
	return map_raised(c.raw()!, w)
}

// XMapSubwindows, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) map_subwindows(w Window) !i32 {
	return map_subwindows(c.raw()!, w)
}

// XMapWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) map_window(w Window) !i32 {
	return map_window(c.raw()!, w)
}

// XMaskEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) mask_event(event_mask CLong, event_return &XEvent) !i32 {
	return mask_event(c.raw()!, event_mask, event_return)
}

// XMoveResizeWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) move_resize_window(w Window, x i32, y i32, width u32, height u32) !i32 {
	return move_resize_window(c.raw()!, w, x, y, width, height)
}

// XMoveWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) move_window(w Window, x i32, y i32) !i32 {
	return move_window(c.raw()!, w, x, y)
}

// XNoOp, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) no_op() !i32 {
	return no_op(c.raw()!)
}

// XParseColor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) parse_color(colormap Colormap, spec string, exact_def_return &XColor) !i32 {
	if spec.contains('\x00') { return error('spec contains NUL') }
	return parse_color(c.raw()!, colormap, &char(spec.str), exact_def_return)
}

// XPeekEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) peek_event(event_return &XEvent) !i32 {
	return peek_event(c.raw()!, event_return)
}

// XPeekIfEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) peek_if_event(event_return &XEvent, arg2 fn (&Display, &XEvent, XPointer) i32, arg XPointer) !i32 {
	return peek_if_event(c.raw()!, event_return, arg2, arg)
}

// XProtocolRevision, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) protocol_revision() !i32 {
	return protocol_revision(c.raw()!)
}

// XProtocolVersion, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) protocol_version() !i32 {
	return protocol_version(c.raw()!)
}

// XPutBackEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) put_back_event(event &XEvent) !i32 {
	return put_back_event(c.raw()!, event)
}

// XPutImage, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) put_image(d Drawable, gc GC, image &XImage, src_x i32, src_y i32, dest_x i32, dest_y i32, width u32, height u32) !i32 {
	return put_image(c.raw()!, d, gc, image, src_x, src_y, dest_x, dest_y, width, height)
}

// XQLength, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) q_length() !i32 {
	return q_length(c.raw()!)
}

// XQueryBestCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_best_cursor(d Drawable, width u32, height u32, width_return &u32, height_return &u32) !i32 {
	return query_best_cursor(c.raw()!, d, width, height, width_return, height_return)
}

// XQueryBestSize, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_best_size(class i32, which_screen Drawable, width u32, height u32, width_return &u32, height_return &u32) !i32 {
	return query_best_size(c.raw()!, class, which_screen, width, height, width_return, height_return)
}

// XQueryBestStipple, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_best_stipple(which_screen Drawable, width u32, height u32, width_return &u32, height_return &u32) !i32 {
	return query_best_stipple(c.raw()!, which_screen, width, height, width_return, height_return)
}

// XQueryBestTile, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_best_tile(which_screen Drawable, width u32, height u32, width_return &u32, height_return &u32) !i32 {
	return query_best_tile(c.raw()!, which_screen, width, height, width_return, height_return)
}

// XQueryColor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_color(colormap Colormap, def_in_out &XColor) !i32 {
	return query_color(c.raw()!, colormap, def_in_out)
}

// XQueryColors, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_colors(colormap Colormap, defs_in_out &XColor, ncolors i32) !i32 {
	return query_colors(c.raw()!, colormap, defs_in_out, ncolors)
}

// XQueryExtension, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_extension(name string, major_opcode_return &i32, first_event_return &i32, first_error_return &i32) !i32 {
	if name.contains('\x00') { return error('name contains NUL') }
	return query_extension(c.raw()!, &char(name.str), major_opcode_return, first_event_return, first_error_return)
}

// XQueryKeymap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_keymap(arg1 &char) !i32 {
	return query_keymap(c.raw()!, arg1)
}

// XQueryPointer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_pointer(w Window, root_return &Window, child_return &Window, root_x_return &i32, root_y_return &i32, win_x_return &i32, win_y_return &i32, mask_return &u32) !i32 {
	return query_pointer(c.raw()!, w, root_return, child_return, root_x_return, root_y_return, win_x_return, win_y_return, mask_return)
}

// XQueryTextExtents, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_text_extents(font_id XID, string_arg string, nchars i32, direction_return &i32, font_ascent_return &i32, font_descent_return &i32, overall_return &XCharStruct) !i32 {
	if string_arg.contains('\x00') { return error('string_arg contains NUL') }
	return query_text_extents(c.raw()!, font_id, &char(string_arg.str), nchars, direction_return, font_ascent_return, font_descent_return, overall_return)
}

// XQueryTextExtents16, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_text_extents16(font_id XID, string_arg &XChar2b, nchars i32, direction_return &i32, font_ascent_return &i32, font_descent_return &i32, overall_return &XCharStruct) !i32 {
	return query_text_extents16(c.raw()!, font_id, string_arg, nchars, direction_return, font_ascent_return, font_descent_return, overall_return)
}

// XQueryTree, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) query_tree(w Window, root_return &Window, parent_return &Window, children_return &&Window, nchildren_return &u32) !i32 {
	return query_tree(c.raw()!, w, root_return, parent_return, children_return, nchildren_return)
}

// XRaiseWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) raise_window(w Window) !i32 {
	return raise_window(c.raw()!, w)
}

// XReadBitmapFile, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) read_bitmap_file(d Drawable, filename string, width_return &u32, height_return &u32, bitmap_return &Pixmap, x_hot_return &i32, y_hot_return &i32) !i32 {
	if filename.contains('\x00') { return error('filename contains NUL') }
	return read_bitmap_file(c.raw()!, d, &char(filename.str), width_return, height_return, bitmap_return, x_hot_return, y_hot_return)
}

// XRebindKeysym, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) rebind_keysym(keysym KeySym, list &KeySym, mod_count i32, string_arg &u8, bytes_string i32) !i32 {
	return rebind_keysym(c.raw()!, keysym, list, mod_count, string_arg, bytes_string)
}

// XRecolorCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) recolor_cursor(cursor Cursor, foreground_color &XColor, background_color &XColor) !i32 {
	return recolor_cursor(c.raw()!, cursor, foreground_color, background_color)
}

// XRemoveFromSaveSet, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) remove_from_save_set(w Window) !i32 {
	return remove_from_save_set(c.raw()!, w)
}

// XRemoveHost, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) remove_host(host &XHostAddress) !i32 {
	return remove_host(c.raw()!, host)
}

// XRemoveHosts, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) remove_hosts(hosts &XHostAddress, num_hosts i32) !i32 {
	return remove_hosts(c.raw()!, hosts, num_hosts)
}

// XReparentWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) reparent_window(w Window, parent Window, x i32, y i32) !i32 {
	return reparent_window(c.raw()!, w, parent, x, y)
}

// XResetScreenSaver, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) reset_screen_saver() !i32 {
	return reset_screen_saver(c.raw()!)
}

// XResizeWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) resize_window(w Window, width u32, height u32) !i32 {
	return resize_window(c.raw()!, w, width, height)
}

// XRestackWindows, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) restack_windows(windows &Window, nwindows i32) !i32 {
	return restack_windows(c.raw()!, windows, nwindows)
}

// XRotateBuffers, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) rotate_buffers(rotate i32) !i32 {
	return rotate_buffers(c.raw()!, rotate)
}

// XRotateWindowProperties, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) rotate_window_properties(w Window, properties &Atom, num_prop i32, npositions i32) !i32 {
	return rotate_window_properties(c.raw()!, w, properties, num_prop, npositions)
}

// XScreenCount, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) screen_count() !i32 {
	return screen_count(c.raw()!)
}

// XSelectInput, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) select_input(w Window, event_mask CLong) !i32 {
	return select_input(c.raw()!, w, event_mask)
}

// XSendEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) send_event(w Window, propagate i32, event_mask CLong, event_send &XEvent) !i32 {
	return send_event(c.raw()!, w, propagate, event_mask, event_send)
}

// XSetAccessControl, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_access_control(mode i32) !i32 {
	return set_access_control(c.raw()!, mode)
}

// XSetArcMode, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_arc_mode(gc GC, arc_mode i32) !i32 {
	return set_arc_mode(c.raw()!, gc, arc_mode)
}

// XSetBackground, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_background(gc GC, background CULong) !i32 {
	return set_background(c.raw()!, gc, background)
}

// XSetClipMask, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_clip_mask(gc GC, pixmap Pixmap) !i32 {
	return set_clip_mask(c.raw()!, gc, pixmap)
}

// XSetClipOrigin, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_clip_origin(gc GC, clip_x_origin i32, clip_y_origin i32) !i32 {
	return set_clip_origin(c.raw()!, gc, clip_x_origin, clip_y_origin)
}

// XSetClipRectangles, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_clip_rectangles(gc GC, clip_x_origin i32, clip_y_origin i32, rectangles &XRectangle, n i32, ordering i32) !i32 {
	return set_clip_rectangles(c.raw()!, gc, clip_x_origin, clip_y_origin, rectangles, n, ordering)
}

// XSetCloseDownMode, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_close_down_mode(close_mode i32) !i32 {
	return set_close_down_mode(c.raw()!, close_mode)
}

// XSetCommand, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_command(w Window, argv &&char, argc i32) !i32 {
	return set_command(c.raw()!, w, argv, argc)
}

// XSetDashes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_dashes(gc GC, dash_offset i32, dash_list string, n i32) !i32 {
	if dash_list.contains('\x00') { return error('dash_list contains NUL') }
	return set_dashes(c.raw()!, gc, dash_offset, &char(dash_list.str), n)
}

// XSetFillRule, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_fill_rule(gc GC, fill_rule i32) !i32 {
	return set_fill_rule(c.raw()!, gc, fill_rule)
}

// XSetFillStyle, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_fill_style(gc GC, fill_style i32) !i32 {
	return set_fill_style(c.raw()!, gc, fill_style)
}

// XSetFont, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_font(gc GC, font Font) !i32 {
	return set_font(c.raw()!, gc, font)
}

// XSetFontPath, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_font_path(directories &&char, ndirs i32) !i32 {
	return set_font_path(c.raw()!, directories, ndirs)
}

// XSetForeground, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_foreground(gc GC, foreground CULong) !i32 {
	return set_foreground(c.raw()!, gc, foreground)
}

// XSetFunction, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_function(gc GC, function i32) !i32 {
	return set_function(c.raw()!, gc, function)
}

// XSetGraphicsExposures, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_graphics_exposures(gc GC, graphics_exposures i32) !i32 {
	return set_graphics_exposures(c.raw()!, gc, graphics_exposures)
}

// XSetIconName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_icon_name(w Window, icon_name string) !i32 {
	if icon_name.contains('\x00') { return error('icon_name contains NUL') }
	return set_icon_name(c.raw()!, w, &char(icon_name.str))
}

// XSetInputFocus, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_input_focus(focus Window, revert_to i32, time Time) !i32 {
	return set_input_focus(c.raw()!, focus, revert_to, time)
}

// XSetLineAttributes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_line_attributes(gc GC, line_width u32, line_style i32, cap_style i32, join_style i32) !i32 {
	return set_line_attributes(c.raw()!, gc, line_width, line_style, cap_style, join_style)
}

// XSetModifierMapping, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_modifier_mapping(modmap &XModifierKeymap) !i32 {
	return set_modifier_mapping(c.raw()!, modmap)
}

// XSetPlaneMask, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_plane_mask(gc GC, plane_mask CULong) !i32 {
	return set_plane_mask(c.raw()!, gc, plane_mask)
}

// XSetPointerMapping, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_pointer_mapping(map_arg &u8, nmap i32) !i32 {
	return set_pointer_mapping(c.raw()!, map_arg, nmap)
}

// XSetScreenSaver, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_screen_saver(timeout i32, interval i32, prefer_blanking i32, allow_exposures i32) !i32 {
	return set_screen_saver(c.raw()!, timeout, interval, prefer_blanking, allow_exposures)
}

// XSetSelectionOwner, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_selection_owner(selection Atom, owner Window, time Time) !i32 {
	return set_selection_owner(c.raw()!, selection, owner, time)
}

// XSetState, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_state(gc GC, foreground CULong, background CULong, function i32, plane_mask CULong) !i32 {
	return set_state(c.raw()!, gc, foreground, background, function, plane_mask)
}

// XSetStipple, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_stipple(gc GC, stipple Pixmap) !i32 {
	return set_stipple(c.raw()!, gc, stipple)
}

// XSetSubwindowMode, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_subwindow_mode(gc GC, subwindow_mode i32) !i32 {
	return set_subwindow_mode(c.raw()!, gc, subwindow_mode)
}

// XSetTSOrigin, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_ts_origin(gc GC, ts_x_origin i32, ts_y_origin i32) !i32 {
	return set_ts_origin(c.raw()!, gc, ts_x_origin, ts_y_origin)
}

// XSetTile, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_tile(gc GC, tile Pixmap) !i32 {
	return set_tile(c.raw()!, gc, tile)
}

// XSetWindowBackground, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_window_background(w Window, background_pixel CULong) !i32 {
	return set_window_background(c.raw()!, w, background_pixel)
}

// XSetWindowBackgroundPixmap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_window_background_pixmap(w Window, background_pixmap Pixmap) !i32 {
	return set_window_background_pixmap(c.raw()!, w, background_pixmap)
}

// XSetWindowBorder, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_window_border(w Window, border_pixel CULong) !i32 {
	return set_window_border(c.raw()!, w, border_pixel)
}

// XSetWindowBorderPixmap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_window_border_pixmap(w Window, border_pixmap Pixmap) !i32 {
	return set_window_border_pixmap(c.raw()!, w, border_pixmap)
}

// XSetWindowBorderWidth, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_window_border_width(w Window, width u32) !i32 {
	return set_window_border_width(c.raw()!, w, width)
}

// XSetWindowColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_window_colormap(w Window, colormap Colormap) !i32 {
	return set_window_colormap(c.raw()!, w, colormap)
}

// XStoreBuffer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) store_buffer(bytes string, nbytes i32, buffer i32) !i32 {
	if bytes.contains('\x00') { return error('bytes contains NUL') }
	return store_buffer(c.raw()!, &char(bytes.str), nbytes, buffer)
}

// XStoreBytes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) store_bytes(bytes string, nbytes i32) !i32 {
	if bytes.contains('\x00') { return error('bytes contains NUL') }
	return store_bytes(c.raw()!, &char(bytes.str), nbytes)
}

// XStoreColor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) store_color(colormap Colormap, color &XColor) !i32 {
	return store_color(c.raw()!, colormap, color)
}

// XStoreColors, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) store_colors(colormap Colormap, color &XColor, ncolors i32) !i32 {
	return store_colors(c.raw()!, colormap, color, ncolors)
}

// XStoreName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) store_name(w Window, window_name string) !i32 {
	if window_name.contains('\x00') { return error('window_name contains NUL') }
	return store_name(c.raw()!, w, &char(window_name.str))
}

// XStoreNamedColor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) store_named_color(colormap Colormap, color string, pixel CULong, flags i32) !i32 {
	if color.contains('\x00') { return error('color contains NUL') }
	return store_named_color(c.raw()!, colormap, &char(color.str), pixel, flags)
}

// XTranslateCoordinates, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) translate_coordinates(src_w Window, dest_w Window, src_x i32, src_y i32, dest_x_return &i32, dest_y_return &i32, child_return &Window) !i32 {
	return translate_coordinates(c.raw()!, src_w, dest_w, src_x, src_y, dest_x_return, dest_y_return, child_return)
}

// XUndefineCursor, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) undefine_cursor(w Window) !i32 {
	return undefine_cursor(c.raw()!, w)
}

// XUngrabButton, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) ungrab_button(button u32, modifiers u32, grab_window Window) !i32 {
	return ungrab_button(c.raw()!, button, modifiers, grab_window)
}

// XUngrabKey, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) ungrab_key(keycode i32, modifiers u32, grab_window Window) !i32 {
	return ungrab_key(c.raw()!, keycode, modifiers, grab_window)
}

// XUngrabKeyboard, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) ungrab_keyboard(time Time) !i32 {
	return ungrab_keyboard(c.raw()!, time)
}

// XUngrabPointer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) ungrab_pointer(time Time) !i32 {
	return ungrab_pointer(c.raw()!, time)
}

// XUngrabServer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) ungrab_server() !i32 {
	return ungrab_server(c.raw()!)
}

// XUninstallColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) uninstall_colormap(colormap Colormap) !i32 {
	return uninstall_colormap(c.raw()!, colormap)
}

// XUnloadFont, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) unload_font(font Font) !i32 {
	return unload_font(c.raw()!, font)
}

// XUnmapSubwindows, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) unmap_subwindows(w Window) !i32 {
	return unmap_subwindows(c.raw()!, w)
}

// XUnmapWindow, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) unmap_window(w Window) !i32 {
	return unmap_window(c.raw()!, w)
}

// XVendorRelease, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) vendor_release() !i32 {
	return vendor_release(c.raw()!)
}

// XWarpPointer, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) warp_pointer(src_w Window, dest_w Window, src_x i32, src_y i32, src_width u32, src_height u32, dest_x i32, dest_y i32) !i32 {
	return warp_pointer(c.raw()!, src_w, dest_w, src_x, src_y, src_width, src_height, dest_x, dest_y)
}

// XWindowEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) window_event(w Window, event_mask CLong, event_return &XEvent) !i32 {
	return window_event(c.raw()!, w, event_mask, event_return)
}

// XWriteBitmapFile, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) write_bitmap_file(filename string, bitmap Pixmap, width u32, height u32, x_hot i32, y_hot i32) !i32 {
	if filename.contains('\x00') { return error('filename contains NUL') }
	return write_bitmap_file(c.raw()!, &char(filename.str), bitmap, width, height, x_hot, y_hot)
}

// XOpenOM, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) open_om(rdb voidptr, res_name string, res_class string) !XOM {
	if res_name.contains('\x00') { return error('res_name contains NUL') }
	if res_class.contains('\x00') { return error('res_class contains NUL') }
	return open_om(c.raw()!, rdb, &char(res_name.str), &char(res_class.str))
}

// XCreateFontSet, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) create_font_set(base_font_name_list string, missing_charset_list &&&char, missing_charset_count &i32, def_string &&char) !XFontSet {
	if base_font_name_list.contains('\x00') { return error('base_font_name_list contains NUL') }
	return create_font_set(c.raw()!, &char(base_font_name_list.str), missing_charset_list, missing_charset_count, def_string)
}

// XFreeFontSet, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_font_set(font_set XFontSet) ! {
	free_font_set(c.raw()!, font_set)
}

// XmbDrawText, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) mb_draw_text(d Drawable, gc GC, x i32, y i32, text_items &XmbTextItem, nitems i32) ! {
	mb_draw_text(c.raw()!, d, gc, x, y, text_items, nitems)
}

// XwcDrawText, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) wc_draw_text(d Drawable, gc GC, x i32, y i32, text_items &XwcTextItem, nitems i32) ! {
	wc_draw_text(c.raw()!, d, gc, x, y, text_items, nitems)
}

// Xutf8DrawText, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) utf8_draw_text(d Drawable, gc GC, x i32, y i32, text_items &XmbTextItem, nitems i32) ! {
	utf8_draw_text(c.raw()!, d, gc, x, y, text_items, nitems)
}

// XmbDrawString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) mb_draw_string(d Drawable, font_set XFontSet, gc GC, x i32, y i32, text string, bytes_text i32) ! {
	if text.contains('\x00') { return error('text contains NUL') }
	mb_draw_string(c.raw()!, d, font_set, gc, x, y, &char(text.str), bytes_text)
}

// XwcDrawString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) wc_draw_string(d Drawable, font_set XFontSet, gc GC, x i32, y i32, text &i32, num_wchars i32) ! {
	wc_draw_string(c.raw()!, d, font_set, gc, x, y, text, num_wchars)
}

// Xutf8DrawString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) utf8_draw_string(d Drawable, font_set XFontSet, gc GC, x i32, y i32, text string, bytes_text i32) ! {
	if text.contains('\x00') { return error('text contains NUL') }
	utf8_draw_string(c.raw()!, d, font_set, gc, x, y, &char(text.str), bytes_text)
}

// XmbDrawImageString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) mb_draw_image_string(d Drawable, font_set XFontSet, gc GC, x i32, y i32, text string, bytes_text i32) ! {
	if text.contains('\x00') { return error('text contains NUL') }
	mb_draw_image_string(c.raw()!, d, font_set, gc, x, y, &char(text.str), bytes_text)
}

// XwcDrawImageString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) wc_draw_image_string(d Drawable, font_set XFontSet, gc GC, x i32, y i32, text &i32, num_wchars i32) ! {
	wc_draw_image_string(c.raw()!, d, font_set, gc, x, y, text, num_wchars)
}

// Xutf8DrawImageString, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) utf8_draw_image_string(d Drawable, font_set XFontSet, gc GC, x i32, y i32, text string, bytes_text i32) ! {
	if text.contains('\x00') { return error('text contains NUL') }
	utf8_draw_image_string(c.raw()!, d, font_set, gc, x, y, &char(text.str), bytes_text)
}

// XOpenIM, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) open_im(rdb voidptr, res_name &char, res_class &char) !XIM {
	return open_im(c.raw()!, rdb, res_name, res_class)
}

// XRegisterIMInstantiateCallback, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) register_im_instantiate_callback(rdb voidptr, res_name &char, res_class &char, callback XIDProc, client_data XPointer) !i32 {
	return register_im_instantiate_callback(c.raw()!, rdb, res_name, res_class, callback, client_data)
}

// XUnregisterIMInstantiateCallback, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) unregister_im_instantiate_callback(rdb voidptr, res_name &char, res_class &char, callback XIDProc, client_data XPointer) !i32 {
	return unregister_im_instantiate_callback(c.raw()!, rdb, res_name, res_class, callback, client_data)
}

// XInternalConnectionNumbers, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) internal_connection_numbers(fd_return &&i32, count_return &i32) !i32 {
	return internal_connection_numbers(c.raw()!, fd_return, count_return)
}

// XProcessInternalConnection, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) process_internal_connection(fd i32) ! {
	process_internal_connection(c.raw()!, fd)
}

// XAddConnectionWatch, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) add_connection_watch(callback XConnectionWatchProc, client_data XPointer) !i32 {
	return add_connection_watch(c.raw()!, callback, client_data)
}

// XRemoveConnectionWatch, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) remove_connection_watch(callback XConnectionWatchProc, client_data XPointer) ! {
	remove_connection_watch(c.raw()!, callback, client_data)
}

// XGetEventData, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_event_data(cookie &XGenericEventCookie) !i32 {
	return get_event_data(c.raw()!, cookie)
}

// XFreeEventData, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) free_event_data(cookie &XGenericEventCookie) ! {
	free_event_data(c.raw()!, cookie)
}

// XrmSetDatabase, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xrm_set_database(database XrmDatabase) ! {
	xrm_set_database(c.raw()!, database)
}

// XrmGetDatabase, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xrm_get_database() !XrmDatabase {
	return xrm_get_database(c.raw()!)
}

// XDeleteContext, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) delete_context(rid XID, context XContext) !i32 {
	return delete_context(c.raw()!, rid, context)
}

// XFindContext, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) find_context(rid XID, context XContext, data_return &XPointer) !i32 {
	return find_context(c.raw()!, rid, context, data_return)
}

// XGetClassHint, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_class_hint(w Window, class_hints_return &XClassHint) !i32 {
	return get_class_hint(c.raw()!, w, class_hints_return)
}

// XGetIconSizes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_icon_sizes(w Window, size_list_return &&XIconSize, count_return &i32) !i32 {
	return get_icon_sizes(c.raw()!, w, size_list_return, count_return)
}

// XGetNormalHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_normal_hints(w Window, hints_return &XSizeHints) !i32 {
	return get_normal_hints(c.raw()!, w, hints_return)
}

// XGetRGBColormaps, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_rgb_colormaps(w Window, stdcmap_return &&XStandardColormap, count_return &i32, property Atom) !i32 {
	return get_rgb_colormaps(c.raw()!, w, stdcmap_return, count_return, property)
}

// XGetSizeHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_size_hints(w Window, hints_return &XSizeHints, property Atom) !i32 {
	return get_size_hints(c.raw()!, w, hints_return, property)
}

// XGetStandardColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_standard_colormap(w Window, colormap_return &XStandardColormap, property Atom) !i32 {
	return get_standard_colormap(c.raw()!, w, colormap_return, property)
}

// XGetTextProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_text_property(window Window, text_prop_return &XTextProperty, property Atom) !i32 {
	return get_text_property(c.raw()!, window, text_prop_return, property)
}

// XGetVisualInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_visual_info(vinfo_mask CLong, vinfo_template &XVisualInfo, nitems_return &i32) !&XVisualInfo {
	return get_visual_info(c.raw()!, vinfo_mask, vinfo_template, nitems_return)
}

// XGetWMClientMachine, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_client_machine(w Window, text_prop_return &XTextProperty) !i32 {
	return get_wm_client_machine(c.raw()!, w, text_prop_return)
}

// XGetWMHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_hints(w Window) !&XWMHints {
	return get_wm_hints(c.raw()!, w)
}

// XGetWMIconName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_icon_name(w Window, text_prop_return &XTextProperty) !i32 {
	return get_wm_icon_name(c.raw()!, w, text_prop_return)
}

// XGetWMName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_name(w Window, text_prop_return &XTextProperty) !i32 {
	return get_wm_name(c.raw()!, w, text_prop_return)
}

// XGetWMNormalHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_normal_hints(w Window, hints_return &XSizeHints, supplied_return &CLong) !i32 {
	return get_wm_normal_hints(c.raw()!, w, hints_return, supplied_return)
}

// XGetWMSizeHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_wm_size_hints(w Window, hints_return &XSizeHints, supplied_return &CLong, property Atom) !i32 {
	return get_wm_size_hints(c.raw()!, w, hints_return, supplied_return, property)
}

// XGetZoomHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) get_zoom_hints(w Window, zhints_return &XSizeHints) !i32 {
	return get_zoom_hints(c.raw()!, w, zhints_return)
}

// XMatchVisualInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) match_visual_info(screen i32, depth i32, class i32, vinfo_return &XVisualInfo) !i32 {
	return match_visual_info(c.raw()!, screen, depth, class, vinfo_return)
}

// XSaveContext, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) save_context(rid XID, context XContext, data string) !i32 {
	if data.contains('\x00') { return error('data contains NUL') }
	return save_context(c.raw()!, rid, context, &char(data.str))
}

// XSetClassHint, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_class_hint(w Window, class_hints &XClassHint) !i32 {
	return set_class_hint(c.raw()!, w, class_hints)
}

// XSetIconSizes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_icon_sizes(w Window, size_list &XIconSize, count i32) !i32 {
	return set_icon_sizes(c.raw()!, w, size_list, count)
}

// XSetNormalHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_normal_hints(w Window, hints &XSizeHints) !i32 {
	return set_normal_hints(c.raw()!, w, hints)
}

// XSetRGBColormaps, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_rgb_colormaps(w Window, stdcmaps &XStandardColormap, count i32, property Atom) ! {
	set_rgb_colormaps(c.raw()!, w, stdcmaps, count, property)
}

// XSetSizeHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_size_hints(w Window, hints &XSizeHints, property Atom) !i32 {
	return set_size_hints(c.raw()!, w, hints, property)
}

// XSetStandardProperties, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_standard_properties(w Window, window_name string, icon_name string, icon_pixmap Pixmap, argv &&char, argc i32, hints &XSizeHints) !i32 {
	if window_name.contains('\x00') { return error('window_name contains NUL') }
	if icon_name.contains('\x00') { return error('icon_name contains NUL') }
	return set_standard_properties(c.raw()!, w, &char(window_name.str), &char(icon_name.str), icon_pixmap, argv, argc, hints)
}

// XSetTextProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_text_property(w Window, text_prop &XTextProperty, property Atom) ! {
	set_text_property(c.raw()!, w, text_prop, property)
}

// XSetWMClientMachine, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_client_machine(w Window, text_prop &XTextProperty) ! {
	set_wm_client_machine(c.raw()!, w, text_prop)
}

// XSetWMHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_hints(w Window, wm_hints &XWMHints) !i32 {
	return set_wm_hints(c.raw()!, w, wm_hints)
}

// XSetWMIconName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_icon_name(w Window, text_prop &XTextProperty) ! {
	set_wm_icon_name(c.raw()!, w, text_prop)
}

// XSetWMName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_name(w Window, text_prop &XTextProperty) ! {
	set_wm_name(c.raw()!, w, text_prop)
}

// XSetWMNormalHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_normal_hints(w Window, hints &XSizeHints) ! {
	set_wm_normal_hints(c.raw()!, w, hints)
}

// XSetWMProperties, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_properties(w Window, window_name &XTextProperty, icon_name &XTextProperty, argv &&char, argc i32, normal_hints &XSizeHints, wm_hints &XWMHints, class_hints &XClassHint) ! {
	set_wm_properties(c.raw()!, w, window_name, icon_name, argv, argc, normal_hints, wm_hints, class_hints)
}

// XmbSetWMProperties, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) mb_set_wm_properties(w Window, window_name string, icon_name string, argv &&char, argc i32, normal_hints &XSizeHints, wm_hints &XWMHints, class_hints &XClassHint) ! {
	if window_name.contains('\x00') { return error('window_name contains NUL') }
	if icon_name.contains('\x00') { return error('icon_name contains NUL') }
	mb_set_wm_properties(c.raw()!, w, &char(window_name.str), &char(icon_name.str), argv, argc, normal_hints, wm_hints, class_hints)
}

// Xutf8SetWMProperties, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) utf8_set_wm_properties(w Window, window_name string, icon_name string, argv &&char, argc i32, normal_hints &XSizeHints, wm_hints &XWMHints, class_hints &XClassHint) ! {
	if window_name.contains('\x00') { return error('window_name contains NUL') }
	if icon_name.contains('\x00') { return error('icon_name contains NUL') }
	utf8_set_wm_properties(c.raw()!, w, &char(window_name.str), &char(icon_name.str), argv, argc, normal_hints, wm_hints, class_hints)
}

// XSetWMSizeHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_wm_size_hints(w Window, hints &XSizeHints, property Atom) ! {
	set_wm_size_hints(c.raw()!, w, hints, property)
}

// XSetRegion, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_region(gc GC, r Region) !i32 {
	return set_region(c.raw()!, gc, r)
}

// XSetStandardColormap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_standard_colormap(w Window, colormap &XStandardColormap, property Atom) ! {
	set_standard_colormap(c.raw()!, w, colormap, property)
}

// XSetZoomHints, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) set_zoom_hints(w Window, zhints &XSizeHints) !i32 {
	return set_zoom_hints(c.raw()!, w, zhints)
}

// XmbTextListToTextProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) mb_text_list_to_text_property(list &&char, count i32, style XICCEncodingStyle, text_prop_return &XTextProperty) !i32 {
	return mb_text_list_to_text_property(c.raw()!, list, count, style, text_prop_return)
}

// XwcTextListToTextProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) wc_text_list_to_text_property(list &&i32, count i32, style XICCEncodingStyle, text_prop_return &XTextProperty) !i32 {
	return wc_text_list_to_text_property(c.raw()!, list, count, style, text_prop_return)
}

// Xutf8TextListToTextProperty, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) utf8_text_list_to_text_property(list &&char, count i32, style XICCEncodingStyle, text_prop_return &XTextProperty) !i32 {
	return utf8_text_list_to_text_property(c.raw()!, list, count, style, text_prop_return)
}

// XmbTextPropertyToTextList, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) mb_text_property_to_text_list(text_prop &XTextProperty, list_return &&&char, count_return &i32) !i32 {
	return mb_text_property_to_text_list(c.raw()!, text_prop, list_return, count_return)
}

// XwcTextPropertyToTextList, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) wc_text_property_to_text_list(text_prop &XTextProperty, list_return &&&i32, count_return &i32) !i32 {
	return wc_text_property_to_text_list(c.raw()!, text_prop, list_return, count_return)
}

// Xutf8TextPropertyToTextList, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) utf8_text_property_to_text_list(text_prop &XTextProperty, list_return &&&char, count_return &i32) !i32 {
	return utf8_text_property_to_text_list(c.raw()!, text_prop, list_return, count_return)
}

// XWMGeometry, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) wm_geometry(screen_number i32, user_geometry string, default_geometry string, border_width u32, hints &XSizeHints, x_return &i32, y_return &i32, width_return &i32, height_return &i32, gravity_return &i32) !i32 {
	if user_geometry.contains('\x00') { return error('user_geometry contains NUL') }
	if default_geometry.contains('\x00') { return error('default_geometry contains NUL') }
	return wm_geometry(c.raw()!, screen_number, &char(user_geometry.str), &char(default_geometry.str), border_width, hints, x_return, y_return, width_return, height_return, gravity_return)
}

// XkbQueryExtension, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_query_extension(opcode_return &i32, event_base_return &i32, error_base_return &i32, major_rtrn &i32, minor_rtrn &i32) !i32 {
	return xkb_query_extension(c.raw()!, opcode_return, event_base_return, error_base_return, major_rtrn, minor_rtrn)
}

// XkbUseExtension, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_use_extension(major_rtrn &i32, minor_rtrn &i32) !i32 {
	return xkb_use_extension(c.raw()!, major_rtrn, minor_rtrn)
}

// XkbSetXlibControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_xlib_controls(affect u32, values u32) !u32 {
	return xkb_set_xlib_controls(c.raw()!, affect, values)
}

// XkbGetXlibControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_xlib_controls() !u32 {
	return xkb_get_xlib_controls(c.raw()!)
}

// XkbKeycodeToKeysym, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_keycode_to_keysym(kc KeyCode, group i32, level i32) !KeySym {
	return xkb_keycode_to_keysym(c.raw()!, kc, group, level)
}

// XkbKeysymToModifiers, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_keysym_to_modifiers(ks KeySym) !u32 {
	return xkb_keysym_to_modifiers(c.raw()!, ks)
}

// XkbLookupKeySym, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_lookup_key_sym(keycode KeyCode, modifiers u32, modifiers_return &u32, keysym_return &KeySym) !i32 {
	return xkb_lookup_key_sym(c.raw()!, keycode, modifiers, modifiers_return, keysym_return)
}

// XkbLookupKeyBinding, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_lookup_key_binding(sym_rtrn KeySym, mods u32, buffer &char, nbytes i32, extra_rtrn &i32) !i32 {
	return xkb_lookup_key_binding(c.raw()!, sym_rtrn, mods, buffer, nbytes, extra_rtrn)
}

// XkbTranslateKeySym, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_translate_key_sym(sym_return &KeySym, modifiers u32, buffer &char, nbytes i32, extra_rtrn &i32) !i32 {
	return xkb_translate_key_sym(c.raw()!, sym_return, modifiers, buffer, nbytes, extra_rtrn)
}

// XkbSetAutoRepeatRate, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_auto_repeat_rate(device_spec u32, delay u32, interval u32) !i32 {
	return xkb_set_auto_repeat_rate(c.raw()!, device_spec, delay, interval)
}

// XkbGetAutoRepeatRate, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_auto_repeat_rate(device_spec u32, delay_rtrn &u32, interval_rtrn &u32) !i32 {
	return xkb_get_auto_repeat_rate(c.raw()!, device_spec, delay_rtrn, interval_rtrn)
}

// XkbChangeEnabledControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_change_enabled_controls(device_spec u32, affect u32, values u32) !i32 {
	return xkb_change_enabled_controls(c.raw()!, device_spec, affect, values)
}

// XkbDeviceBell, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_device_bell(win Window, device_spec i32, bell_class i32, bell_id i32, percent i32, name Atom) !i32 {
	return xkb_device_bell(c.raw()!, win, device_spec, bell_class, bell_id, percent, name)
}

// XkbForceDeviceBell, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_force_device_bell(device_spec i32, bell_class i32, bell_id i32, percent i32) !i32 {
	return xkb_force_device_bell(c.raw()!, device_spec, bell_class, bell_id, percent)
}

// XkbDeviceBellEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_device_bell_event(win Window, device_spec i32, bell_class i32, bell_id i32, percent i32, name Atom) !i32 {
	return xkb_device_bell_event(c.raw()!, win, device_spec, bell_class, bell_id, percent, name)
}

// XkbBell, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_bell(win Window, percent i32, name Atom) !i32 {
	return xkb_bell(c.raw()!, win, percent, name)
}

// XkbForceBell, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_force_bell(percent i32) !i32 {
	return xkb_force_bell(c.raw()!, percent)
}

// XkbBellEvent, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_bell_event(win Window, percent i32, name Atom) !i32 {
	return xkb_bell_event(c.raw()!, win, percent, name)
}

// XkbSelectEvents, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_select_events(device_id u32, affect u32, values u32) !i32 {
	return xkb_select_events(c.raw()!, device_id, affect, values)
}

// XkbSelectEventDetails, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_select_event_details(device_id u32, event_type u32, affect CULong, details CULong) !i32 {
	return xkb_select_event_details(c.raw()!, device_id, event_type, affect, details)
}

// XkbGetIndicatorState, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_indicator_state(device_spec u32, p_state_rtrn &u32) !i32 {
	return xkb_get_indicator_state(c.raw()!, device_spec, p_state_rtrn)
}

// XkbGetDeviceIndicatorState, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_device_indicator_state(device_spec u32, led_class u32, led_id u32, p_state_rtrn &u32) !i32 {
	return xkb_get_device_indicator_state(c.raw()!, device_spec, led_class, led_id, p_state_rtrn)
}

// XkbGetIndicatorMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_indicator_map(which CULong, desc XkbDescPtr) !i32 {
	return xkb_get_indicator_map(c.raw()!, which, desc)
}

// XkbSetIndicatorMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_indicator_map(which CULong, desc XkbDescPtr) !i32 {
	return xkb_set_indicator_map(c.raw()!, which, desc)
}

// XkbGetNamedIndicator, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_named_indicator(name Atom, p_ndx_rtrn &i32, p_state_rtrn &i32, p_map_rtrn XkbIndicatorMapPtr, p_real_rtrn &i32) !i32 {
	return xkb_get_named_indicator(c.raw()!, name, p_ndx_rtrn, p_state_rtrn, p_map_rtrn, p_real_rtrn)
}

// XkbGetNamedDeviceIndicator, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_named_device_indicator(device_spec u32, led_class u32, led_id u32, name Atom, p_ndx_rtrn &i32, p_state_rtrn &i32, p_map_rtrn XkbIndicatorMapPtr, p_real_rtrn &i32) !i32 {
	return xkb_get_named_device_indicator(c.raw()!, device_spec, led_class, led_id, name, p_ndx_rtrn, p_state_rtrn, p_map_rtrn, p_real_rtrn)
}

// XkbSetNamedIndicator, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_named_indicator(name Atom, change_state i32, state i32, create_new_map i32, p_map XkbIndicatorMapPtr) !i32 {
	return xkb_set_named_indicator(c.raw()!, name, change_state, state, create_new_map, p_map)
}

// XkbSetNamedDeviceIndicator, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_named_device_indicator(device_spec u32, led_class u32, led_id u32, name Atom, change_state i32, state i32, create_new_map i32, p_map XkbIndicatorMapPtr) !i32 {
	return xkb_set_named_device_indicator(c.raw()!, device_spec, led_class, led_id, name, change_state, state, create_new_map, p_map)
}

// XkbLockModifiers, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_lock_modifiers(device_spec u32, affect u32, values u32) !i32 {
	return xkb_lock_modifiers(c.raw()!, device_spec, affect, values)
}

// XkbLatchModifiers, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_latch_modifiers(device_spec u32, affect u32, values u32) !i32 {
	return xkb_latch_modifiers(c.raw()!, device_spec, affect, values)
}

// XkbLockGroup, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_lock_group(device_spec u32, group u32) !i32 {
	return xkb_lock_group(c.raw()!, device_spec, group)
}

// XkbLatchGroup, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_latch_group(device_spec u32, group u32) !i32 {
	return xkb_latch_group(c.raw()!, device_spec, group)
}

// XkbSetServerInternalMods, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_server_internal_mods(device_spec u32, affect_real u32, real_values u32, affect_virtual u32, virtual_values u32) !i32 {
	return xkb_set_server_internal_mods(c.raw()!, device_spec, affect_real, real_values, affect_virtual, virtual_values)
}

// XkbSetIgnoreLockMods, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_ignore_lock_mods(device_spec u32, affect_real u32, real_values u32, affect_virtual u32, virtual_values u32) !i32 {
	return xkb_set_ignore_lock_mods(c.raw()!, device_spec, affect_real, real_values, affect_virtual, virtual_values)
}

// XkbGetMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_map(which u32, device_spec u32) !XkbDescPtr {
	return xkb_get_map(c.raw()!, which, device_spec)
}

// XkbGetUpdatedMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_updated_map(which u32, desc XkbDescPtr) !i32 {
	return xkb_get_updated_map(c.raw()!, which, desc)
}

// XkbGetMapChanges, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_map_changes(xkb XkbDescPtr, changes XkbMapChangesPtr) !i32 {
	return xkb_get_map_changes(c.raw()!, xkb, changes)
}

// XkbGetKeyTypes, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_key_types(first u32, num u32, xkb XkbDescPtr) !i32 {
	return xkb_get_key_types(c.raw()!, first, num, xkb)
}

// XkbGetKeySyms, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_key_syms(first u32, num u32, xkb XkbDescPtr) !i32 {
	return xkb_get_key_syms(c.raw()!, first, num, xkb)
}

// XkbGetKeyActions, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_key_actions(first u32, num u32, xkb XkbDescPtr) !i32 {
	return xkb_get_key_actions(c.raw()!, first, num, xkb)
}

// XkbGetKeyBehaviors, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_key_behaviors(first_key u32, n_keys u32, desc XkbDescPtr) !i32 {
	return xkb_get_key_behaviors(c.raw()!, first_key, n_keys, desc)
}

// XkbGetVirtualMods, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_virtual_mods(which u32, desc XkbDescPtr) !i32 {
	return xkb_get_virtual_mods(c.raw()!, which, desc)
}

// XkbGetKeyExplicitComponents, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_key_explicit_components(first_key u32, n_keys u32, desc XkbDescPtr) !i32 {
	return xkb_get_key_explicit_components(c.raw()!, first_key, n_keys, desc)
}

// XkbGetKeyModifierMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_key_modifier_map(first_key u32, n_keys u32, desc XkbDescPtr) !i32 {
	return xkb_get_key_modifier_map(c.raw()!, first_key, n_keys, desc)
}

// XkbGetKeyVirtualModMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_key_virtual_mod_map(first u32, num u32, xkb XkbDescPtr) !i32 {
	return xkb_get_key_virtual_mod_map(c.raw()!, first, num, xkb)
}

// XkbGetControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_controls(which CULong, desc XkbDescPtr) !i32 {
	return xkb_get_controls(c.raw()!, which, desc)
}

// XkbSetControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_controls(which CULong, desc XkbDescPtr) !i32 {
	return xkb_set_controls(c.raw()!, which, desc)
}

// XkbGetCompatMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_compat_map(which u32, xkb XkbDescPtr) !i32 {
	return xkb_get_compat_map(c.raw()!, which, xkb)
}

// XkbSetCompatMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_compat_map(which u32, xkb XkbDescPtr, update_actions i32) !i32 {
	return xkb_set_compat_map(c.raw()!, which, xkb, update_actions)
}

// XkbGetNames, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_names(which u32, desc XkbDescPtr) !i32 {
	return xkb_get_names(c.raw()!, which, desc)
}

// XkbSetNames, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_names(which u32, first_type u32, n_types u32, desc XkbDescPtr) !i32 {
	return xkb_set_names(c.raw()!, which, first_type, n_types, desc)
}

// XkbChangeNames, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_change_names(xkb XkbDescPtr, changes XkbNameChangesPtr) !i32 {
	return xkb_change_names(c.raw()!, xkb, changes)
}

// XkbGetState, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_state(device_spec u32, rtrn_state XkbStatePtr) !i32 {
	return xkb_get_state(c.raw()!, device_spec, rtrn_state)
}

// XkbSetMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_map(which u32, desc XkbDescPtr) !i32 {
	return xkb_set_map(c.raw()!, which, desc)
}

// XkbChangeMap, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_change_map(desc XkbDescPtr, changes XkbMapChangesPtr) !i32 {
	return xkb_change_map(c.raw()!, desc, changes)
}

// XkbSetDetectableAutoRepeat, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_detectable_auto_repeat(detectable i32, supported &i32) !i32 {
	return xkb_set_detectable_auto_repeat(c.raw()!, detectable, supported)
}

// XkbGetDetectableAutoRepeat, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_detectable_auto_repeat(supported &i32) !i32 {
	return xkb_get_detectable_auto_repeat(c.raw()!, supported)
}

// XkbSetAutoResetControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_auto_reset_controls(changes u32, auto_ctrls &u32, auto_values &u32) !i32 {
	return xkb_set_auto_reset_controls(c.raw()!, changes, auto_ctrls, auto_values)
}

// XkbGetAutoResetControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_auto_reset_controls(auto_ctrls &u32, auto_ctrl_values &u32) !i32 {
	return xkb_get_auto_reset_controls(c.raw()!, auto_ctrls, auto_ctrl_values)
}

// XkbSetPerClientControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_per_client_controls(change u32, values &u32) !i32 {
	return xkb_set_per_client_controls(c.raw()!, change, values)
}

// XkbGetPerClientControls, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_per_client_controls(ctrls &u32) !i32 {
	return xkb_get_per_client_controls(c.raw()!, ctrls)
}

// XkbListComponents, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_list_components(device_spec u32, ptrns XkbComponentNamesPtr, max_inout &i32) !XkbComponentListPtr {
	return xkb_list_components(c.raw()!, device_spec, ptrns, max_inout)
}

// XkbGetKeyboard, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_keyboard(which u32, device_spec u32) !XkbDescPtr {
	return xkb_get_keyboard(c.raw()!, which, device_spec)
}

// XkbGetKeyboardByName, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_keyboard_by_name(device_spec u32, names XkbComponentNamesPtr, want u32, need u32, load i32) !XkbDescPtr {
	return xkb_get_keyboard_by_name(c.raw()!, device_spec, names, want, need, load)
}

// XkbGetDeviceInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_device_info(which u32, device_spec u32, led_class u32, led_id u32) !XkbDeviceInfoPtr {
	return xkb_get_device_info(c.raw()!, which, device_spec, led_class, led_id)
}

// XkbGetDeviceInfoChanges, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_device_info_changes(devi XkbDeviceInfoPtr, changes XkbDeviceChangesPtr) !i32 {
	return xkb_get_device_info_changes(c.raw()!, devi, changes)
}

// XkbGetDeviceButtonActions, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_device_button_actions(devi XkbDeviceInfoPtr, all i32, first u32, n_btns u32) !i32 {
	return xkb_get_device_button_actions(c.raw()!, devi, all, first, n_btns)
}

// XkbGetDeviceLedInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_get_device_led_info(devi XkbDeviceInfoPtr, arg2 u32, arg3 u32, arg4 u32) !i32 {
	return xkb_get_device_led_info(c.raw()!, devi, arg2, arg3, arg4)
}

// XkbSetDeviceInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_device_info(which u32, devi XkbDeviceInfoPtr) !i32 {
	return xkb_set_device_info(c.raw()!, which, devi)
}

// XkbChangeDeviceInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_change_device_info(desc XkbDeviceInfoPtr, changes XkbDeviceChangesPtr) !i32 {
	return xkb_change_device_info(c.raw()!, desc, changes)
}

// XkbSetDeviceLedInfo, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_device_led_info(devi XkbDeviceInfoPtr, led_class u32, led_id u32, which u32) !i32 {
	return xkb_set_device_led_info(c.raw()!, devi, led_class, led_id, which)
}

// XkbSetDeviceButtonActions, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_device_button_actions(devi XkbDeviceInfoPtr, first u32, n_btns u32) !i32 {
	return xkb_set_device_button_actions(c.raw()!, devi, first, n_btns)
}

// XkbSetDebuggingFlags, borrowing this connection. Other ownership follows the raw call.
pub fn (c &Connection) xkb_set_debugging_flags(mask u32, flags u32, msg &char, ctrls_mask u32, ctrls u32, rtrn_flags &u32, rtrn_ctrls &u32) !i32 {
	return xkb_set_debugging_flags(c.raw()!, mask, flags, msg, ctrls_mask, ctrls, rtrn_flags, rtrn_ctrls)
}
