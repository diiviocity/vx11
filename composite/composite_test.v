module composite

import vx11

#include "@VMODROOT/composite/tests/abi.h"

fn C.vx11_composite_test_constants(&i32) &vx11.CLong
fn C.vx11_composite_test_name() &char

fn test_constants_match_headers() {
	mut count := i32(0)
	values := C.vx11_composite_test_constants(&count)
	expected := [i64(major_version), minor_version, redirect_automatic, redirect_manual,
		x_query_version, x_redirect_window, x_redirect_subwindows, x_unredirect_window,
		x_unredirect_subwindows, x_create_region_from_border_clip, x_name_window_pixmap,
		x_get_overlay_window, x_release_overlay_window, number_requests, number_events, library_major,
		library_minor, library_revision, library_version]
	assert int(count) == expected.len
	for i, value in expected {
		assert value == i64(unsafe { values[i] }), 'constant ${i}'
	}
	assert name == unsafe { cstring_to_vstring(C.vx11_composite_test_name()) }
}

fn test_linked_library_version() {
	assert version() == library_version
}
