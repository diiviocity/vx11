// Native RandR helpers. Snapshots are V-owned copies; Extension borrows its
// connection and owns no server resources.
module randr

import vx11
import vx11.render

// Extension borrows its connection. Close the connection after its last use;
// methods on a closed connection return an error.
@[heap; noinit]
pub struct Extension {
	connection &vx11.Connection
pub:
	event_base int
	error_base int
	major      int
	minor      int
}

pub fn available(connection &vx11.Connection) !bool {
	mut events := i32(0)
	mut errors := i32(0)
	return query_extension(connection.raw()!, &events, &errors) != 0
}

// bind negotiates the protocol version. Call it before selecting RandR events:
// libXrandr converts extension events only after the extension is queried.
pub fn bind(connection &vx11.Connection) !&Extension {
	d := connection.raw()!
	mut events := i32(0)
	mut errors := i32(0)
	if query_extension(d, &events, &errors) == 0 {
		return error('RandR extension is unavailable')
	}
	mut major := i32(0)
	mut minor := i32(0)
	if query_version(d, &major, &minor) == 0 { return error('cannot query RandR version') }
	return &Extension{ connection: connection, event_base: int(events), error_base: int(errors), major: int(major), minor: int(minor) }
}

// supports reports whether the negotiated version is at least major.minor.
pub fn (e &Extension) supports(major int, minor int) bool {
	return e.major > major || (e.major == major && e.minor >= minor)
}

fn (e &Extension) require(major int, minor int, feature string) ! {
	if !e.supports(major, minor) {
		return error('${feature} requires RandR ${major}.${minor}; server provides ${e.major}.${e.minor}')
	}
}

fn check_window(window vx11.Window) ! {
	if window == 0 { return error('invalid window') }
}

fn c_string(p &char, length i32) string {
	if p == unsafe { nil } || length <= 0 { return '' }
	return unsafe { (&u8(p)).vstring_with_len(int(length)).clone() }
}

// c_string_z copies a NUL-terminated C string; NULL becomes ''.
fn c_string_z(p &char) string {
	if p == unsafe { nil } { return '' }
	return unsafe { cstring_to_vstring(p) }
}

fn copy_list[T](p &T, count i32) ![]T {
	if count < 0 || (p == unsafe { nil } && count != 0) { return error('invalid RandR list') }
	mut result := []T{cap: int(count)}
	for i in 0 .. int(count) { result << unsafe { p[i] } }
	return result
}

fn status_error(operation string, status i32) IError {
	reason := match int(status) {
		set_config_invalid_config_time { 'the screen configuration changed; query it again and retry' }
		set_config_invalid_time { 'a newer configuration was applied first' }
		set_config_failed { 'the server could not apply it' }
		else { 'status ${status}' }
	}
	return error('${operation} failed: ${reason}')
}

fn fits_i16(value int) bool { return value >= -32768 && value <= 32767 }

fn fits_u16(value int) bool { return value >= 0 && value <= 65535 }

// valid_rotation reports whether r is exactly one rotation plus optional reflections.
pub fn valid_rotation(r Rotation) bool {
	if r & ~(rotate_0 | rotate_90 | rotate_180 | rotate_270 | reflect_x | reflect_y) != 0 {
		return false
	}
	turns := r & (rotate_0 | rotate_90 | rotate_180 | rotate_270)
	return turns != 0 && turns & (turns - 1) == 0
}

// swaps_axes reports whether r turns the output by 90 or 270 degrees.
pub fn swaps_axes(r Rotation) bool { return r & (rotate_90 | rotate_270) != 0 }

// identity_transform returns the 16.16 fixed-point identity matrix.
pub fn identity_transform() render.Transform {
	mut t := render.Transform{}
	for i in 0 .. 3 { t.matrix[i][i] = render.fixed(1.0) }
	return t
}

// Events

// watch selects RandR events on window, normally a root window. mask combines
// the *_notify_mask constants; 0 stops delivery. Bits that the negotiated
// version does not define are rejected locally.
pub fn (e &Extension) watch(window vx11.Window, mask int) ! {
	check_window(window)!
	if mask < 0 || mask > 0xff { return error('invalid RandR event mask') }
	if mask & (crtc_change_notify_mask | output_change_notify_mask | output_property_notify_mask) != 0 {
		e.require(1, 2, 'CRTC and output events')!
	}
	if mask & (provider_change_notify_mask | provider_property_notify_mask | resource_change_notify_mask) != 0 {
		e.require(1, 4, 'provider and resource events')!
	}
	if mask & lease_notify_mask != 0 { e.require(1, 6, 'lease events')! }
	select_input(e.connection.raw()!, window, i32(mask))
}

// screen_change copies a screen change event after checking its server-assigned type.
pub fn (e &Extension) screen_change(event vx11.Event) ?XRRScreenChangeNotifyEvent {
	if event.kind != e.event_base + screen_change_notify { return none }
	return unsafe { *(&XRRScreenChangeNotifyEvent(&event.raw)) }
}

fn (e &Extension) notify_subtype(event vx11.Event) ?int {
	if event.kind != e.event_base + notify { return none }
	return int(unsafe { (&XRRNotifyEvent(&event.raw)).subtype })
}

pub fn (e &Extension) crtc_change(event vx11.Event) ?XRRCrtcChangeNotifyEvent {
	if e.notify_subtype(event)? != notify_crtc_change { return none }
	return unsafe { *(&XRRCrtcChangeNotifyEvent(&event.raw)) }
}

pub fn (e &Extension) output_change(event vx11.Event) ?XRROutputChangeNotifyEvent {
	if e.notify_subtype(event)? != notify_output_change { return none }
	return unsafe { *(&XRROutputChangeNotifyEvent(&event.raw)) }
}

pub fn (e &Extension) output_property_change(event vx11.Event) ?XRROutputPropertyNotifyEvent {
	if e.notify_subtype(event)? != notify_output_property { return none }
	return unsafe { *(&XRROutputPropertyNotifyEvent(&event.raw)) }
}

pub fn (e &Extension) provider_change(event vx11.Event) ?XRRProviderChangeNotifyEvent {
	if e.notify_subtype(event)? != notify_provider_change { return none }
	return unsafe { *(&XRRProviderChangeNotifyEvent(&event.raw)) }
}

pub fn (e &Extension) provider_property_change(event vx11.Event) ?XRRProviderPropertyNotifyEvent {
	if e.notify_subtype(event)? != notify_provider_property { return none }
	return unsafe { *(&XRRProviderPropertyNotifyEvent(&event.raw)) }
}

pub fn (e &Extension) resource_change(event vx11.Event) ?XRRResourceChangeNotifyEvent {
	if e.notify_subtype(event)? != notify_resource_change { return none }
	return unsafe { *(&XRRResourceChangeNotifyEvent(&event.raw)) }
}

// update_configuration refreshes Xlib's cached screen size, used by
// Connection.dimensions, from a screen change event or a root ConfigureNotify.
// Pass every such event; false means the event was not a configuration change.
pub fn (e &Extension) update_configuration(event vx11.Event) !bool {
	d := e.connection.raw()!
	mut raw := event.raw
	// Compare addresses: V compares struct references by value.
	if voidptr(unsafe { raw.xany.display }) != voidptr(d) { return false }
	return update_configuration(&raw) != 0
}

// Version 1.0 and 1.1 screen configurations

pub struct ScreenSize {
pub:
	width     int
	height    int
	mm_width  int
	mm_height int
}

// ScreenInfo is a V-owned snapshot of the RandR 1.0/1.1 configuration of the
// screen containing a window. rates[i] lists refresh rates in Hz for sizes[i].
pub struct ScreenInfo {
pub:
	timestamp        vx11.Time
	config_timestamp vx11.Time
	sizes            []ScreenSize
	rates            [][]int
	size_index       int
	rotation         Rotation
	rotations        Rotation
	rate             int
}

pub fn (e &Extension) screen_info(window vx11.Window) !ScreenInfo {
	check_window(window)!
	config := get_screen_info(e.connection.raw()!, window)
	if config == unsafe { nil } { return error('cannot query RandR screen information') }
	defer { free_screen_config_info(config) }
	return screen_info_from(config)!
}

fn screen_info_from(config &XRRScreenConfiguration) !ScreenInfo {
	mut config_time := vx11.Time(0)
	time := config_times(config, &config_time)
	mut current := Rotation(0)
	supported := config_rotations(config, &current)
	mut count := i32(0)
	raw_sizes := copy_list(config_sizes(config, &count), count)!
	mut screen_sizes := []ScreenSize{cap: raw_sizes.len}
	mut size_rates := [][]int{cap: raw_sizes.len}
	for i, s in raw_sizes {
		screen_sizes << ScreenSize{int(s.width), int(s.height), int(s.mwidth), int(s.mheight)}
		mut rate_count := i32(0)
		rates_for_size := copy_list(config_rates(config, i32(i), &rate_count), rate_count)!
		size_rates << rates_for_size.map(int(it))
	}
	mut rotation := Rotation(0)
	index := config_current_configuration(config, &rotation)
	return ScreenInfo{ timestamp: time, config_timestamp: config_time, sizes: screen_sizes, rates: size_rates, size_index: int(index), rotation: rotation, rotations: supported, rate: int(config_current_rate(config)) }
}

// set_screen_config applies one of screen_info's sizes. rate 0 lets the server
// choose. This is the whole-screen RandR 1.0 interface; prefer set_crtc on 1.2+.
pub fn (e &Extension) set_screen_config(window vx11.Window, size_index int, rotation Rotation, rate int) ! {
	check_window(window)!
	d := e.connection.raw()!
	config := get_screen_info(d, window)
	if config == unsafe { nil } { return error('cannot query RandR screen information') }
	defer { free_screen_config_info(config) }
	info := screen_info_from(config)!
	if size_index < 0 || size_index >= info.sizes.len { return error('invalid screen size index') }
	if !valid_rotation(rotation) || rotation & ~info.rotations != 0 {
		return error('unsupported screen rotation')
	}
	if rate < 0 || rate > 32767 || (rate != 0 && rate !in info.rates[size_index]) {
		return error('unsupported refresh rate for this screen size')
	}
	status := set_screen_config_and_rate(d, config, vx11.Drawable(window), i32(size_index), rotation, i16(rate), 0)
	if status != set_config_success { return status_error('screen configuration', status) }
}

// Version 1.2 screen resources

pub struct SizeRange {
pub:
	min_width  int
	min_height int
	max_width  int
	max_height int
}

pub fn (e &Extension) size_range(window vx11.Window) !SizeRange {
	e.require(1, 2, 'screen size ranges')!
	check_window(window)!
	mut min_w := i32(0)
	mut min_h := i32(0)
	mut max_w := i32(0)
	mut max_h := i32(0)
	if get_screen_size_range(e.connection.raw()!, window, &min_w, &min_h, &max_w, &max_h) == 0 {
		return error('cannot query RandR screen size range')
	}
	return SizeRange{int(min_w), int(min_h), int(max_w), int(max_h)}
}

// set_screen_size resizes the screen of window. The size must lie within
// size_range, and every enabled CRTC must fit inside it (shrink or move CRTCs
// first). When both physical sizes are 0, the screen's current DPI is kept.
pub fn (e &Extension) set_screen_size(window vx11.Window, width int, height int, mm_width int, mm_height int) ! {
	limits := e.size_range(window)!
	if width < limits.min_width || width > limits.max_width || height < limits.min_height || height > limits.max_height {
		return error('screen size ${width}x${height} is outside ${limits.min_width}x${limits.min_height} to ${limits.max_width}x${limits.max_height}')
	}
	d := e.connection.raw()!
	mut mm_w := mm_width
	mut mm_h := mm_height
	if mm_w == 0 && mm_h == 0 {
		screen := screen_of(d, window)!
		old_w := int(vx11.display_width(d, screen))
		old_h := int(vx11.display_height(d, screen))
		if old_w <= 0 || old_h <= 0 { return error('cannot determine the current screen DPI') }
		// Round so that shrinking and restoring a size does not drift.
		mm_w = int((i64(width) * i64(vx11.display_width_mm(d, screen)) + i64(old_w) / 2) / i64(old_w))
		mm_h = int((i64(height) * i64(vx11.display_height_mm(d, screen)) + i64(old_h) / 2) / i64(old_h))
		if mm_w < 1 { mm_w = 1 }
		if mm_h < 1 { mm_h = 1 }
	} else if mm_w <= 0 || mm_h <= 0 {
		return error('physical screen size must be positive, or both 0 to keep the DPI')
	}
	set_screen_size(d, window, i32(width), i32(height), i32(mm_w), i32(mm_h))
}

fn screen_of(d &vx11.Display, window vx11.Window) !int {
	mut root := vx11.Window(0)
	mut x := i32(0)
	mut y := i32(0)
	mut w := u32(0)
	mut h := u32(0)
	mut border := u32(0)
	mut depth := u32(0)
	if vx11.get_geometry(d, vx11.Drawable(window), &root, &x, &y, &w, &h, &border, &depth) == 0 {
		return error('cannot query window geometry')
	}
	screen := root_to_screen(d, root)
	if screen < 0 { return error('window is not on a known screen') }
	return int(screen)
}

pub struct ModeInfo {
pub:
	id           RRMode
	name         string
	width        int
	height       int
	dot_clock    u64
	h_sync_start int
	h_sync_end   int
	h_total      int
	h_skew       int
	v_sync_start int
	v_sync_end   int
	v_total      int
	flags        ModeFlags
}

// refresh_rate returns the vertical refresh in Hz, or 0 when timings are unknown.
pub fn (m ModeInfo) refresh_rate() f64 {
	mut v_total := f64(m.v_total)
	if m.flags & double_scan != 0 { v_total *= 2 }
	if m.flags & interlace != 0 { v_total /= 2 }
	if m.h_total == 0 || v_total == 0 { return 0 }
	return f64(m.dot_clock) / (f64(m.h_total) * v_total)
}

fn mode_from(m XRRModeInfo) ModeInfo {
	return ModeInfo{ id: m.id, name: c_string(m.name, i32(m.nameLength)), width: int(m.width), height: int(m.height), dot_clock: u64(m.dotClock), h_sync_start: int(m.hSyncStart), h_sync_end: int(m.hSyncEnd), h_total: int(m.hTotal), h_skew: int(m.hSkew), v_sync_start: int(m.vSyncStart), v_sync_end: int(m.vSyncEnd), v_total: int(m.vTotal), flags: m.modeFlags }
}

// OutputInfo is a V-owned snapshot. The first `preferred` entries of modes are
// the output's preferred modes. crtc is 0 when nothing drives the output.
pub struct OutputInfo {
pub:
	id             RROutput
	timestamp      vx11.Time
	name           string
	crtc           RRCrtc
	mm_width       u64
	mm_height      u64
	connection     ConnectionStatus
	subpixel_order SubpixelOrder
	crtcs          []RRCrtc
	clones         []RROutput
	modes          []RRMode
	preferred      int
}

pub fn (o OutputInfo) connected() bool { return o.connection == connected }

pub fn (o OutputInfo) preferred_modes() []RRMode { return o.modes[..o.preferred].clone() }

// CrtcInfo is a V-owned snapshot. mode is 0 when the CRTC is disabled; rotations
// holds every supported rotation and reflection bit.
pub struct CrtcInfo {
pub:
	id        RRCrtc
	timestamp vx11.Time
	x         int
	y         int
	width     int
	height    int
	mode      RRMode
	rotation  Rotation
	rotations Rotation
	outputs   []RROutput
	possible  []RROutput
}

pub fn (c CrtcInfo) enabled() bool { return c.mode != 0 }

// Resources is a V-owned snapshot of a screen's CRTCs, outputs and modes.
// IDs stay valid across snapshots; refresh the snapshot after change events.
pub struct Resources {
pub:
	timestamp        vx11.Time
	config_timestamp vx11.Time
	crtcs            []CrtcInfo
	outputs          []OutputInfo
	modes            []ModeInfo
}

pub fn (r Resources) output(id RROutput) ?OutputInfo {
	for o in r.outputs { if o.id == id { return o } }
	return none
}

pub fn (r Resources) output_named(name string) ?OutputInfo {
	for o in r.outputs { if o.name == name { return o } }
	return none
}

pub fn (r Resources) crtc(id RRCrtc) ?CrtcInfo {
	for c in r.crtcs { if c.id == id { return c } }
	return none
}

pub fn (r Resources) mode(id RRMode) ?ModeInfo {
	for m in r.modes { if m.id == id { return m } }
	return none
}

pub fn (r Resources) mode_named(name string) ?ModeInfo {
	for m in r.modes { if m.name == name { return m } }
	return none
}

// raw_resources returns an owned XRRScreenResources; callers free it.
fn (e &Extension) raw_resources(d &vx11.Display, window vx11.Window, poll bool) !&XRRScreenResources {
	e.require(1, 2, 'screen resources')!
	check_window(window)!
	p := if poll || !e.supports(1, 3) {
		get_screen_resources(d, window)
	} else {
		get_screen_resources_current(d, window)
	}
	if p == unsafe { nil } { return error('cannot query RandR screen resources') }
	return p
}

fn output_from(d &vx11.Display, res &XRRScreenResources, id RROutput) !OutputInfo {
	p := get_output_info(d, res, id)
	if p == unsafe { nil } { return error('cannot query RandR output 0x${u64(id):x}') }
	defer { free_output_info(p) }
	modes := copy_list(p.modes, p.nmode)!
	if p.npreferred < 0 || p.npreferred > p.nmode { return error('invalid preferred mode count') }
	return OutputInfo{ id: id, timestamp: p.timestamp, name: c_string(p.name, p.nameLen), crtc: p.crtc, mm_width: u64(p.mm_width), mm_height: u64(p.mm_height), connection: p.connection, subpixel_order: p.subpixel_order, crtcs: copy_list(p.crtcs, p.ncrtc)!, clones: copy_list(p.clones, p.nclone)!, modes: modes, preferred: int(p.npreferred) }
}

fn crtc_from(d &vx11.Display, res &XRRScreenResources, id RRCrtc) !CrtcInfo {
	p := get_crtc_info(d, res, id)
	if p == unsafe { nil } { return error('cannot query RandR CRTC 0x${u64(id):x}') }
	defer { free_crtc_info(p) }
	return CrtcInfo{ id: id, timestamp: p.timestamp, x: int(p.x), y: int(p.y), width: int(p.width), height: int(p.height), mode: p.mode, rotation: p.rotation, rotations: p.rotations, outputs: copy_list(p.outputs, p.noutput)!, possible: copy_list(p.possible, p.npossible)! }
}

fn snapshot(d &vx11.Display, res &XRRScreenResources) !Resources {
	crtc_ids := copy_list(res.crtcs, res.ncrtc)!
	output_ids := copy_list(res.outputs, res.noutput)!
	raw_modes := copy_list(res.modes, res.nmode)!
	mut crtcs := []CrtcInfo{cap: crtc_ids.len}
	for id in crtc_ids { crtcs << crtc_from(d, res, id)! }
	mut outputs := []OutputInfo{cap: output_ids.len}
	for id in output_ids { outputs << output_from(d, res, id)! }
	return Resources{ timestamp: res.timestamp, config_timestamp: res.configTimestamp, crtcs: crtcs, outputs: outputs, modes: raw_modes.map(mode_from(it)) }
}

// resources snapshots the screen of window without probing hardware on RandR
// 1.3+ servers. It issues one request per CRTC and output.
pub fn (e &Extension) resources(window vx11.Window) !Resources {
	d := e.connection.raw()!
	res := e.raw_resources(d, window, false)!
	defer { free_screen_resources(res) }
	return snapshot(d, res)!
}

// poll_resources asks the server to probe outputs first, which can block for a
// noticeable time. Use it to detect monitors without hotplug events.
pub fn (e &Extension) poll_resources(window vx11.Window) !Resources {
	d := e.connection.raw()!
	res := e.raw_resources(d, window, true)!
	defer { free_screen_resources(res) }
	return snapshot(d, res)!
}

// CrtcConfig describes a CRTC configuration. A zero mode with no outputs
// disables the CRTC; otherwise mode must be valid for every listed output.
@[params]
pub struct CrtcConfig {
pub:
	x        int
	y        int
	mode     RRMode
	rotation Rotation = rotate_0
	outputs  []RROutput
}

// set_crtc validates config against the current server state and applies it.
// The CRTC must fit inside the screen: grow it with set_screen_size first and
// shrink it afterwards. Fails if the configuration changes concurrently.
pub fn (e &Extension) set_crtc(window vx11.Window, crtc RRCrtc, config CrtcConfig) ! {
	if !fits_i16(config.x) || !fits_i16(config.y) { return error('CRTC position is outside X11 limits') }
	if (config.mode == 0) != (config.outputs.len == 0) {
		return error('a CRTC needs both a mode and outputs, or neither')
	}
	if !valid_rotation(config.rotation) { return error('rotation must be exactly one rotate_* bit plus optional reflections') }
	d := e.connection.raw()!
	res := e.raw_resources(d, window, false)!
	defer { free_screen_resources(res) }
	if crtc !in copy_list(res.crtcs, res.ncrtc)! { return error('unknown CRTC 0x${u64(crtc):x}') }
	info := crtc_from(d, res, crtc)!
	if config.mode != 0 && config.rotation & ~info.rotations != 0 {
		return error('CRTC does not support this rotation')
	}
	raw_modes := copy_list(res.modes, res.nmode)!
	mode_ids := raw_modes.map(it.id)
	if config.mode != 0 && config.mode !in mode_ids {
		return error('unknown mode 0x${u64(config.mode):x}')
	}
	output_ids := copy_list(res.outputs, res.noutput)!
	for i, output in config.outputs {
		if output in config.outputs[..i] { return error('duplicate output in CRTC configuration') }
		if output !in output_ids { return error('unknown output 0x${u64(output):x}') }
		if output !in info.possible { return error('output 0x${u64(output):x} cannot use this CRTC') }
		if config.mode !in output_from(d, res, output)!.modes {
			return error('mode is not available on output 0x${u64(output):x}')
		}
	}
	// libXrandr reads no output when the count is 0.
	status := set_crtc_config(d, res, crtc, 0, i32(config.x), i32(config.y), config.mode, config.rotation, unsafe { &RROutput(config.outputs.data) }, i32(config.outputs.len))
	if status != set_config_success { return status_error('CRTC configuration', status) }
}

pub fn (e &Extension) disable_crtc(window vx11.Window, crtc RRCrtc) ! {
	e.set_crtc(window, crtc, CrtcConfig{})!
}

// Modes

// create_mode adds a user-defined mode to the screen of window; id is ignored.
// The server owns the mode until destroy_mode or server reset, even after
// this client disconnects if an output still uses it.
pub fn (e &Extension) create_mode(window vx11.Window, mode ModeInfo) !RRMode {
	if mode.name == '' || mode.name.len > 65535 { return error('mode name must be 1 to 65535 bytes') }
	if mode.width < 1 || mode.height < 1 || !fits_u16(mode.width) || !fits_u16(mode.height) {
		return error('invalid mode dimensions')
	}
	for timing in [mode.h_sync_start, mode.h_sync_end, mode.h_total, mode.h_skew, mode.v_sync_start, mode.v_sync_end, mode.v_total] {
		if !fits_u16(timing) { return error('mode timing is outside X11 limits') }
	}
	if mode.dot_clock > 0xffffffff || u64(mode.flags) > 0xffffffff { return error('mode clock or flags exceed 32 bits') }
	d := e.connection.raw()!
	res := e.raw_resources(d, window, false)!
	defer { free_screen_resources(res) }
	for m in copy_list(res.modes, res.nmode)! {
		if c_string(m.name, i32(m.nameLength)) == mode.name { return error('a mode named "${mode.name}" already exists') }
	}
	mut p := alloc_mode_info(&char(mode.name.str), i32(mode.name.len))
	if p == unsafe { nil } { return error('cannot allocate mode information') }
	defer { free_mode_info(p) }
	p.width = u32(mode.width)
	p.height = u32(mode.height)
	p.dotClock = vx11.CULong(mode.dot_clock)
	p.hSyncStart = u32(mode.h_sync_start)
	p.hSyncEnd = u32(mode.h_sync_end)
	p.hTotal = u32(mode.h_total)
	p.hSkew = u32(mode.h_skew)
	p.vSyncStart = u32(mode.v_sync_start)
	p.vSyncEnd = u32(mode.v_sync_end)
	p.vTotal = u32(mode.v_total)
	p.modeFlags = mode.flags
	id := create_mode(d, window, p)
	if id == 0 { return error('cannot create mode "${mode.name}"') }
	return id
}

// destroy_mode deletes a mode made by create_mode. It must not be in use by a
// CRTC or still be added to an output.
pub fn (e &Extension) destroy_mode(window vx11.Window, mode RRMode) ! {
	r := e.resources(window)!
	r.mode(mode) or { return error('unknown mode 0x${u64(mode):x}') }
	for c in r.crtcs { if c.mode == mode { return error('mode is in use by a CRTC') } }
	for o in r.outputs { if mode in o.modes { return error('mode is still added to output ${o.name}') } }
	destroy_mode(e.connection.raw()!, mode)
}

// add_output_mode makes a created mode available to set_crtc on output.
pub fn (e &Extension) add_output_mode(window vx11.Window, output RROutput, mode RRMode) ! {
	r := e.resources(window)!
	o := r.output(output) or { return error('unknown output 0x${u64(output):x}') }
	r.mode(mode) or { return error('unknown mode 0x${u64(mode):x}') }
	if mode in o.modes { return }
	add_output_mode(e.connection.raw()!, output, mode)
}

// delete_output_mode removes a mode added with add_output_mode. The mode must
// not be active on the output's CRTC.
pub fn (e &Extension) delete_output_mode(window vx11.Window, output RROutput, mode RRMode) ! {
	r := e.resources(window)!
	o := r.output(output) or { return error('unknown output 0x${u64(output):x}') }
	if mode !in o.modes { return error('mode is not added to output ${o.name}') }
	if o.crtc != 0 {
		if c := r.crtc(o.crtc) {
			if c.mode == mode { return error('mode is active on output ${o.name}') }
		}
	}
	delete_output_mode(e.connection.raw()!, output, mode)
}

// Gamma

// Gamma holds one 16-bit ramp per channel; all channels have the CRTC's gamma size.
pub struct Gamma {
pub:
	red   []u16
	green []u16
	blue  []u16
}

// CRTC methods without a window argument take IDs from a current snapshot;
// stale IDs raise asynchronous X errors.
pub fn (e &Extension) gamma_size(crtc RRCrtc) !int {
	e.require(1, 2, 'CRTC gamma')!
	return int(get_crtc_gamma_size(e.connection.raw()!, crtc))
}

pub fn (e &Extension) gamma(crtc RRCrtc) !Gamma {
	e.require(1, 2, 'CRTC gamma')!
	p := get_crtc_gamma(e.connection.raw()!, crtc)
	if p == unsafe { nil } { return error('cannot query CRTC gamma') }
	defer { free_gamma(p) }
	return Gamma{copy_list(p.red, p.size)!, copy_list(p.green, p.size)!, copy_list(p.blue, p.size)!}
}

pub fn (e &Extension) set_gamma(crtc RRCrtc, gamma Gamma) ! {
	size := e.gamma_size(crtc)!
	if size == 0 { return error('CRTC has no gamma ramp') }
	if gamma.red.len != size || gamma.green.len != size || gamma.blue.len != size {
		return error('gamma ramps must each have ${size} entries')
	}
	mut p := alloc_gamma(i32(size))
	if p == unsafe { nil } { return error('cannot allocate gamma ramp') }
	defer { free_gamma(p) }
	unsafe {
		vmemcpy(p.red, gamma.red.data, size * int(sizeof(u16)))
		vmemcpy(p.green, gamma.green.data, size * int(sizeof(u16)))
		vmemcpy(p.blue, gamma.blue.data, size * int(sizeof(u16)))
	}
	set_crtc_gamma(e.connection.raw()!, crtc, p)
}

// Version 1.3: primary output, transforms and panning

// primary_output returns 0 when the screen has no primary output.
pub fn (e &Extension) primary_output(window vx11.Window) !RROutput {
	e.require(1, 3, 'primary outputs')!
	check_window(window)!
	return get_output_primary(e.connection.raw()!, window)
}

// set_primary_output marks output as primary; 0 clears the primary output.
pub fn (e &Extension) set_primary_output(window vx11.Window, output RROutput) ! {
	e.require(1, 3, 'primary outputs')!
	d := e.connection.raw()!
	if output != 0 {
		res := e.raw_resources(d, window, false)!
		defer { free_screen_resources(res) }
		if output !in copy_list(res.outputs, res.noutput)! { return error('unknown output 0x${u64(output):x}') }
	}
	set_output_primary(d, window, output)
}

// CrtcTransform holds 16.16 fixed-point matrices and filter parameters. Pending
// values become current with the next set_crtc.
pub struct CrtcTransform {
pub:
	pending_transform render.Transform
	pending_filter    string
	pending_params    []i32
	current_transform render.Transform
	current_filter    string
	current_params    []i32
}

pub fn (e &Extension) crtc_transform(crtc RRCrtc) !CrtcTransform {
	e.require(1, 3, 'CRTC transforms')!
	mut p := &XRRCrtcTransformAttributes(unsafe { nil })
	if get_crtc_transform(e.connection.raw()!, crtc, &p) == 0 || p == unsafe { nil } {
		return error('cannot query CRTC transform')
	}
	defer { vx11.free(p) }
	return CrtcTransform{ pending_transform: p.pendingTransform, pending_filter: c_string_z(p.pendingFilter), pending_params: copy_list(p.pendingParams, p.pendingNparams)!, current_transform: p.currentTransform, current_filter: c_string_z(p.currentFilter), current_params: copy_list(p.currentParams, p.currentNparams)! }
}

// set_crtc_transform stores a pending transform, applied by the next set_crtc.
// filter is an XRender filter name such as render.filter_bilinear, or '' for
// the default. Not every driver supports transforms; unsupported CRTCs raise
// an asynchronous BadValue.
pub fn (e &Extension) set_crtc_transform(crtc RRCrtc, transform render.Transform, filter string, params []i32) ! {
	e.require(1, 3, 'CRTC transforms')!
	if filter.contains('\x00') || filter.len > 65535 { return error('invalid transform filter name') }
	if params.len > 0 && filter == '' { return error('filter parameters require a filter name') }
	if params.len > 0xffff { return error('too many filter parameters') }
	t := transform
	set_crtc_transform(e.connection.raw()!, crtc, &t, &char(filter.str), unsafe { &i32(params.data) }, i32(params.len))
}

// Panning areas are in screen pixels. Width or height 0 disables panning.
pub struct Panning {
pub:
	timestamp     vx11.Time
	left          int
	top           int
	width         int
	height        int
	track_left    int
	track_top     int
	track_width   int
	track_height  int
	border_left   int
	border_top    int
	border_right  int
	border_bottom int
}

pub fn (e &Extension) panning(window vx11.Window, crtc RRCrtc) !Panning {
	e.require(1, 3, 'panning')!
	d := e.connection.raw()!
	res := e.raw_resources(d, window, false)!
	defer { free_screen_resources(res) }
	if crtc !in copy_list(res.crtcs, res.ncrtc)! { return error('unknown CRTC 0x${u64(crtc):x}') }
	p := get_panning(d, res, crtc)
	if p == unsafe { nil } { return error('cannot query CRTC panning') }
	defer { free_panning(p) }
	return Panning{ timestamp: p.timestamp, left: int(p.left), top: int(p.top), width: int(p.width), height: int(p.height), track_left: int(p.track_left), track_top: int(p.track_top), track_width: int(p.track_width), track_height: int(p.track_height), border_left: int(p.border_left), border_top: int(p.border_top), border_right: int(p.border_right), border_bottom: int(p.border_bottom) }
}

// set_panning applies a panning area. Pass the timestamp from panning() to
// detect concurrent changes, or 0 to overwrite. Drivers without panning
// support raise an asynchronous X error.
pub fn (e &Extension) set_panning(window vx11.Window, crtc RRCrtc, panning Panning) ! {
	e.require(1, 3, 'panning')!
	for v in [panning.left, panning.top, panning.width, panning.height, panning.track_left, panning.track_top, panning.track_width, panning.track_height] {
		if !fits_u16(v) { return error('panning area is outside X11 limits') }
	}
	for v in [panning.border_left, panning.border_top, panning.border_right, panning.border_bottom] {
		if !fits_i16(v) { return error('panning border is outside X11 limits') }
	}
	d := e.connection.raw()!
	res := e.raw_resources(d, window, false)!
	defer { free_screen_resources(res) }
	if crtc !in copy_list(res.crtcs, res.ncrtc)! { return error('unknown CRTC 0x${u64(crtc):x}') }
	mut raw := XRRPanning{ timestamp: panning.timestamp, left: u32(panning.left), top: u32(panning.top), width: u32(panning.width), height: u32(panning.height), track_left: u32(panning.track_left), track_top: u32(panning.track_top), track_width: u32(panning.track_width), track_height: u32(panning.track_height), border_left: i32(panning.border_left), border_top: i32(panning.border_top), border_right: i32(panning.border_right), border_bottom: i32(panning.border_bottom) }
	status := set_panning(d, res, crtc, &raw)
	if status != set_config_success { return status_error('panning', status) }
}

// Version 1.4: providers

pub struct AssociatedProvider {
pub:
	id           RRProvider
	capabilities u32
}

// ProviderInfo is a V-owned snapshot. capabilities combines capability_* bits.
pub struct ProviderInfo {
pub:
	id           RRProvider
	name         string
	capabilities u32
	crtcs        []RRCrtc
	outputs      []RROutput
	associated   []AssociatedProvider
}

pub fn (e &Extension) providers(window vx11.Window) ![]ProviderInfo {
	e.require(1, 4, 'providers')!
	d := e.connection.raw()!
	list := get_provider_resources(d, window)
	if list == unsafe { nil } { return error('cannot query RandR providers') }
	defer { free_provider_resources(list) }
	ids := copy_list(list.providers, list.nproviders)!
	if ids.len == 0 { return []ProviderInfo{} }
	res := e.raw_resources(d, window, false)!
	defer { free_screen_resources(res) }
	mut result := []ProviderInfo{cap: ids.len}
	for id in ids { result << provider_from(d, res, id)! }
	return result
}

fn provider_from(d &vx11.Display, res &XRRScreenResources, id RRProvider) !ProviderInfo {
	p := get_provider_info(d, res, id)
	if p == unsafe { nil } { return error('cannot query RandR provider 0x${u64(id):x}') }
	defer { free_provider_info(p) }
	peers := copy_list(p.associated_providers, p.nassociatedproviders)!
	caps := copy_list(p.associated_capability, p.nassociatedproviders)!
	mut associated := []AssociatedProvider{cap: peers.len}
	for i, peer in peers { associated << AssociatedProvider{peer, caps[i]} }
	return ProviderInfo{ id: id, name: c_string(p.name, p.nameLen), capabilities: p.capabilities, crtcs: copy_list(p.crtcs, p.ncrtcs)!, outputs: copy_list(p.outputs, p.noutputs)!, associated: associated }
}

fn find_provider(list []ProviderInfo, id RRProvider) !ProviderInfo {
	for p in list { if p.id == id { return p } }
	return error('unknown provider 0x${u64(id):x}')
}

// set_provider_output_source lets provider display images rendered by source
// (PRIME output). source 0 disconnects it.
pub fn (e &Extension) set_provider_output_source(window vx11.Window, provider RRProvider, source RRProvider) ! {
	list := e.providers(window)!
	sink := find_provider(list, provider)!
	if sink.capabilities & capability_sink_output == 0 { return error('provider ${sink.name} cannot be an output sink') }
	if source != 0 && find_provider(list, source)!.capabilities & capability_source_output == 0 {
		return error('provider 0x${u64(source):x} cannot be an output source')
	}
	set_provider_output_source(e.connection.raw()!, provider, source)
}

// set_provider_offload_sink lets provider offload rendering to sink (PRIME
// render offload). sink 0 disconnects it.
pub fn (e &Extension) set_provider_offload_sink(window vx11.Window, provider RRProvider, sink RRProvider) ! {
	list := e.providers(window)!
	source := find_provider(list, provider)!
	if source.capabilities & capability_source_offload == 0 { return error('provider ${source.name} cannot offload rendering') }
	if sink != 0 && find_provider(list, sink)!.capabilities & capability_sink_offload == 0 {
		return error('provider 0x${u64(sink):x} cannot be an offload sink')
	}
	set_provider_offload_sink(e.connection.raw()!, provider, sink)
}

// Version 1.5: monitors

// Monitor is a V-owned snapshot of a logical monitor. name is an atom; use
// Connection.atom_name to read it. automatic monitors are generated by the server.
pub struct Monitor {
pub:
	name      vx11.Atom
	primary   bool
	automatic bool
	x         int
	y         int
	width     int
	height    int
	mm_width  int
	mm_height int
	outputs   []RROutput
}

// monitors lists logical monitors. active_only omits monitors whose outputs
// are all disabled.
pub fn (e &Extension) monitors(window vx11.Window, active_only bool) ![]Monitor {
	e.require(1, 5, 'monitors')!
	check_window(window)!
	mut count := i32(0)
	p := get_monitors(e.connection.raw()!, window, i32(active_only), &count)
	defer { if p != unsafe { nil } { free_monitors(p) } }
	if count < 0 { return error('cannot query RandR monitors') }
	raw := copy_list(p, count)!
	mut result := []Monitor{cap: raw.len}
	for m in raw {
		result << Monitor{ name: m.name, primary: m.primary != 0, automatic: m.automatic != 0, x: int(m.x), y: int(m.y), width: int(m.width), height: int(m.height), mm_width: int(m.mwidth), mm_height: int(m.mheight), outputs: copy_list(m.outputs, m.noutput)! }
	}
	return result
}

// set_monitor creates a monitor or replaces the one with the same name. Its
// name must be an interned atom that is not an output name. automatic is
// ignored. With outputs and an all-zero geometry, the server tracks the
// bounding box of their CRTCs.
pub fn (e &Extension) set_monitor(window vx11.Window, monitor Monitor) ! {
	e.require(1, 5, 'monitors')!
	if monitor.name == 0 { return error('monitor name atom is required') }
	if !fits_i16(monitor.x) || !fits_i16(monitor.y) || !fits_u16(monitor.width) || !fits_u16(monitor.height) {
		return error('monitor geometry is outside X11 limits')
	}
	if monitor.mm_width < 0 || monitor.mm_height < 0 { return error('monitor physical size must not be negative') }
	if monitor.outputs.len > 0xffff { return error('too many monitor outputs') }
	r := e.resources(window)!
	label := e.connection.atom_name(monitor.name)!
	if _ := r.output_named(label) { return error('monitor name "${label}" is already an output name') }
	for output in monitor.outputs {
		r.output(output) or { return error('unknown output 0x${u64(output):x}') }
	}
	d := e.connection.raw()!
	mut p := allocate_monitor(d, i32(monitor.outputs.len))
	if p == unsafe { nil } { return error('cannot allocate monitor information') }
	defer { free_monitors(p) }
	p.name = monitor.name
	p.primary = i32(monitor.primary)
	p.automatic = 0
	p.x = i32(monitor.x)
	p.y = i32(monitor.y)
	p.width = i32(monitor.width)
	p.height = i32(monitor.height)
	p.mwidth = i32(monitor.mm_width)
	p.mheight = i32(monitor.mm_height)
	for i, output in monitor.outputs { unsafe { p.outputs[i] = output } }
	set_monitor(d, window, p)
}

// delete_monitor removes a monitor made by set_monitor. Automatic monitors
// cannot be deleted.
pub fn (e &Extension) delete_monitor(window vx11.Window, name vx11.Atom) ! {
	for m in e.monitors(window, false)! {
		if m.name == name {
			if m.automatic { return error('automatic monitors cannot be deleted') }
			delete_monitor(e.connection.raw()!, window, name)
			return
		}
	}
	return error('no monitor has this name')
}
