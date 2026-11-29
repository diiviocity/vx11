// Public API from X11/extensions/Xrandr.h and randr.h. The C headers own the ABI.
// Raw calls retain Xlib ownership rules and asynchronous error semantics.
module randr

import vx11
import vx11.render

#flag -lXrandr
#include <X11/extensions/Xrandr.h>

// randr.h

pub const name = 'RANDR'
pub const major_version = 1
pub const minor_version = 6
pub const number_errors = 5
pub const number_events = 2
pub const number_requests = 47

// Minor request opcodes, for decoding XErrorEvent.minor_code.
pub const x_query_version = 0
pub const x_old_get_screen_info = 1
pub const x_1_0_set_screen_config = 2
pub const x_set_screen_config = 2
pub const x_old_screen_change_select_input = 3
pub const x_select_input = 4
pub const x_get_screen_info = 5
pub const x_get_screen_size_range = 6
pub const x_set_screen_size = 7
pub const x_get_screen_resources = 8
pub const x_get_output_info = 9
pub const x_list_output_properties = 10
pub const x_query_output_property = 11
pub const x_configure_output_property = 12
pub const x_change_output_property = 13
pub const x_delete_output_property = 14
pub const x_get_output_property = 15
pub const x_create_mode = 16
pub const x_destroy_mode = 17
pub const x_add_output_mode = 18
pub const x_delete_output_mode = 19
pub const x_get_crtc_info = 20
pub const x_set_crtc_config = 21
pub const x_get_crtc_gamma_size = 22
pub const x_get_crtc_gamma = 23
pub const x_set_crtc_gamma = 24
pub const x_get_screen_resources_current = 25
pub const x_set_crtc_transform = 26
pub const x_get_crtc_transform = 27
pub const x_get_panning = 28
pub const x_set_panning = 29
pub const x_set_output_primary = 30
pub const x_get_output_primary = 31
pub const x_get_providers = 32
pub const x_get_provider_info = 33
pub const x_set_provider_offload_sink = 34
pub const x_set_provider_output_source = 35
pub const x_list_provider_properties = 36
pub const x_query_provider_property = 37
pub const x_configure_provider_property = 38
pub const x_change_provider_property = 39
pub const x_delete_provider_property = 40
pub const x_get_provider_property = 41
pub const x_get_monitors = 42
pub const x_set_monitor = 43
pub const x_delete_monitor = 44
pub const x_create_lease = 45
pub const x_free_lease = 46

pub const transform_unit = 1
pub const transform_scale_up = 2
pub const transform_scale_down = 4
pub const transform_projective = 8

// Event selection bits for select_input.
pub const screen_change_notify_mask = 1
pub const crtc_change_notify_mask = 2
pub const output_change_notify_mask = 4
pub const output_property_notify_mask = 8
pub const provider_change_notify_mask = 16
pub const provider_property_notify_mask = 32
pub const resource_change_notify_mask = 64
pub const lease_notify_mask = 128

// Event codes are offsets from the server-assigned event base.
pub const screen_change_notify = 0
pub const notify = 1

// XRRNotifyEvent subtypes.
pub const notify_crtc_change = 0
pub const notify_output_change = 1
pub const notify_output_property = 2
pub const notify_provider_change = 3
pub const notify_provider_property = 4
pub const notify_resource_change = 5
pub const notify_lease = 6

// C Rotation, SizeID and SubpixelOrder are unsigned short.
pub type Rotation = u16
pub type SizeID = u16
pub type SubpixelOrder = u16
// ConnectionStatus is the randr.h `Connection` typedef, renamed so it cannot be
// confused with vx11.Connection.
pub type ConnectionStatus = u16
// ModeFlags is XRRModeFlags (C unsigned long).
pub type ModeFlags = vx11.CULong

pub const rotate_0 = Rotation(1)
pub const rotate_90 = Rotation(2)
pub const rotate_180 = Rotation(4)
pub const rotate_270 = Rotation(8)
pub const reflect_x = Rotation(16)
pub const reflect_y = Rotation(32)

pub const set_config_success = 0
pub const set_config_invalid_config_time = 1
pub const set_config_invalid_time = 2
pub const set_config_failed = 3

pub const hsync_positive = ModeFlags(0x00000001)
pub const hsync_negative = ModeFlags(0x00000002)
pub const vsync_positive = ModeFlags(0x00000004)
pub const vsync_negative = ModeFlags(0x00000008)
pub const interlace = ModeFlags(0x00000010)
pub const double_scan = ModeFlags(0x00000020)
pub const csync = ModeFlags(0x00000040)
pub const csync_positive = ModeFlags(0x00000080)
pub const csync_negative = ModeFlags(0x00000100)
pub const hskew_present = ModeFlags(0x00000200)
pub const bcast = ModeFlags(0x00000400)
pub const pixel_multiplex = ModeFlags(0x00000800)
pub const double_clock = ModeFlags(0x00001000)
pub const clock_divide_by_2 = ModeFlags(0x00002000)

pub const connected = ConnectionStatus(0)
pub const disconnected = ConnectionStatus(1)
pub const unknown_connection = ConnectionStatus(2)

// Error codes are offsets from the server-assigned error base.
pub const bad_output = 0
pub const bad_crtc = 1
pub const bad_mode = 2
pub const bad_provider = 3
pub const bad_lease = 4

// Conventional output property names; intern them before use.
pub const property_backlight = 'Backlight'
pub const property_edid = 'EDID'
pub const property_signal_format = 'SignalFormat'
pub const property_signal_properties = 'SignalProperties'
pub const property_connector_type = 'ConnectorType'
pub const property_connector_number = 'ConnectorNumber'
pub const property_compatibility_list = 'CompatibilityList'
pub const property_clone_list = 'CloneList'
pub const property_border = 'Border'
pub const property_border_dimensions = 'BorderDimensions'
pub const property_guid = 'GUID'
pub const property_tile = 'TILE'
pub const property_non_desktop = 'non-desktop'

// Provider capability bits.
pub const capability_none = 0
pub const capability_source_output = 1
pub const capability_sink_output = 2
pub const capability_source_offload = 4
pub const capability_sink_offload = 8

// Subpixel orders from render.h, reported in output and screen change events.
pub const subpixel_unknown = SubpixelOrder(0)
pub const subpixel_horizontal_rgb = SubpixelOrder(1)
pub const subpixel_horizontal_bgr = SubpixelOrder(2)
pub const subpixel_vertical_rgb = SubpixelOrder(3)
pub const subpixel_vertical_bgr = SubpixelOrder(4)
pub const subpixel_none = SubpixelOrder(5)

// Xrandr.h

pub type RROutput = vx11.XID
pub type RRCrtc = vx11.XID
pub type RRMode = vx11.XID
pub type RRProvider = vx11.XID

@[typedef]
pub struct C.XRRScreenSize {
pub mut:
	width   i32
	height  i32
	mwidth  i32
	mheight i32
}

pub type XRRScreenSize = C.XRRScreenSize

@[typedef]
pub struct C.XRRScreenChangeNotifyEvent {
pub mut:
	@type            i32
	serial           vx11.CULong
	send_event       i32
	display          &vx11.Display
	window           vx11.Window
	root             vx11.Window
	timestamp        vx11.Time
	config_timestamp vx11.Time
	size_index       SizeID
	subpixel_order   SubpixelOrder
	rotation         Rotation
	width            i32
	height           i32
	mwidth           i32
	mheight          i32
}

pub type XRRScreenChangeNotifyEvent = C.XRRScreenChangeNotifyEvent

@[typedef]
pub struct C.XRRNotifyEvent {
pub mut:
	@type      i32
	serial     vx11.CULong
	send_event i32
	display    &vx11.Display
	window     vx11.Window
	subtype    i32
}

pub type XRRNotifyEvent = C.XRRNotifyEvent

@[typedef]
pub struct C.XRROutputChangeNotifyEvent {
pub mut:
	@type          i32
	serial         vx11.CULong
	send_event     i32
	display        &vx11.Display
	window         vx11.Window
	subtype        i32
	output         RROutput
	crtc           RRCrtc
	mode           RRMode
	rotation       Rotation
	connection     ConnectionStatus
	subpixel_order SubpixelOrder
}

pub type XRROutputChangeNotifyEvent = C.XRROutputChangeNotifyEvent

@[typedef]
pub struct C.XRRCrtcChangeNotifyEvent {
pub mut:
	@type      i32
	serial     vx11.CULong
	send_event i32
	display    &vx11.Display
	window     vx11.Window
	subtype    i32
	crtc       RRCrtc
	mode       RRMode
	rotation   Rotation
	x          i32
	y          i32
	width      u32
	height     u32
}

pub type XRRCrtcChangeNotifyEvent = C.XRRCrtcChangeNotifyEvent

@[typedef]
pub struct C.XRROutputPropertyNotifyEvent {
pub mut:
	@type      i32
	serial     vx11.CULong
	send_event i32
	display    &vx11.Display
	window     vx11.Window
	subtype    i32
	output     RROutput
	property   vx11.Atom
	timestamp  vx11.Time
	state      i32
}

pub type XRROutputPropertyNotifyEvent = C.XRROutputPropertyNotifyEvent

@[typedef]
pub struct C.XRRProviderChangeNotifyEvent {
pub mut:
	@type        i32
	serial       vx11.CULong
	send_event   i32
	display      &vx11.Display
	window       vx11.Window
	subtype      i32
	provider     RRProvider
	timestamp    vx11.Time
	current_role u32
}

pub type XRRProviderChangeNotifyEvent = C.XRRProviderChangeNotifyEvent

@[typedef]
pub struct C.XRRProviderPropertyNotifyEvent {
pub mut:
	@type      i32
	serial     vx11.CULong
	send_event i32
	display    &vx11.Display
	window     vx11.Window
	subtype    i32
	provider   RRProvider
	property   vx11.Atom
	timestamp  vx11.Time
	state      i32
}

pub type XRRProviderPropertyNotifyEvent = C.XRRProviderPropertyNotifyEvent

@[typedef]
pub struct C.XRRResourceChangeNotifyEvent {
pub mut:
	@type      i32
	serial     vx11.CULong
	send_event i32
	display    &vx11.Display
	window     vx11.Window
	subtype    i32
	timestamp  vx11.Time
}

pub type XRRResourceChangeNotifyEvent = C.XRRResourceChangeNotifyEvent

// XRRScreenConfiguration is private to libXrandr; use it only through pointers.
@[typedef]
pub struct C.XRRScreenConfiguration {}

pub type XRRScreenConfiguration = C.XRRScreenConfiguration

@[typedef]
pub struct C.XRRModeInfo {
pub mut:
	id         RRMode
	width      u32
	height     u32
	dotClock   vx11.CULong
	hSyncStart u32
	hSyncEnd   u32
	hTotal     u32
	hSkew      u32
	vSyncStart u32
	vSyncEnd   u32
	vTotal     u32
	name       &char
	nameLength u32
	modeFlags  ModeFlags
}

pub type XRRModeInfo = C.XRRModeInfo

@[typedef]
pub struct C.XRRScreenResources {
pub mut:
	timestamp       vx11.Time
	configTimestamp vx11.Time
	ncrtc           i32
	crtcs           &RRCrtc
	noutput         i32
	outputs         &RROutput
	nmode           i32
	modes           &XRRModeInfo
}

pub type XRRScreenResources = C.XRRScreenResources

@[typedef]
pub struct C.XRROutputInfo {
pub mut:
	timestamp      vx11.Time
	crtc           RRCrtc
	name           &char
	nameLen        i32
	mm_width       vx11.CULong
	mm_height      vx11.CULong
	connection     ConnectionStatus
	subpixel_order SubpixelOrder
	ncrtc          i32
	crtcs          &RRCrtc
	nclone         i32
	clones         &RROutput
	nmode          i32
	npreferred     i32
	modes          &RRMode
}

pub type XRROutputInfo = C.XRROutputInfo

@[typedef]
pub struct C.XRRPropertyInfo {
pub mut:
	pending    i32
	range      i32
	immutable  i32
	num_values i32
	values     &vx11.CLong
}

pub type XRRPropertyInfo = C.XRRPropertyInfo

@[typedef]
pub struct C.XRRCrtcInfo {
pub mut:
	timestamp vx11.Time
	x         i32
	y         i32
	width     u32
	height    u32
	mode      RRMode
	rotation  Rotation
	noutput   i32
	outputs   &RROutput
	rotations Rotation
	npossible i32
	possible  &RROutput
}

pub type XRRCrtcInfo = C.XRRCrtcInfo

@[typedef]
pub struct C.XRRCrtcGamma {
pub mut:
	size  i32
	red   &u16
	green &u16
	blue  &u16
}

pub type XRRCrtcGamma = C.XRRCrtcGamma

// Filter strings and parameter arrays live in the same allocation as the struct.
@[typedef]
pub struct C.XRRCrtcTransformAttributes {
pub mut:
	pendingTransform render.Transform
	pendingFilter    &char
	pendingNparams   i32
	pendingParams    &i32
	currentTransform render.Transform
	currentFilter    &char
	currentNparams   i32
	currentParams    &i32
}

pub type XRRCrtcTransformAttributes = C.XRRCrtcTransformAttributes

@[typedef]
pub struct C.XRRPanning {
pub mut:
	timestamp     vx11.Time
	left          u32
	top           u32
	width         u32
	height        u32
	track_left    u32
	track_top     u32
	track_width   u32
	track_height  u32
	border_left   i32
	border_top    i32
	border_right  i32
	border_bottom i32
}

pub type XRRPanning = C.XRRPanning

@[typedef]
pub struct C.XRRProviderResources {
pub mut:
	timestamp  vx11.Time
	nproviders i32
	providers  &RRProvider
}

pub type XRRProviderResources = C.XRRProviderResources

@[typedef]
pub struct C.XRRProviderInfo {
pub mut:
	capabilities          u32
	ncrtcs                i32
	crtcs                 &RRCrtc
	noutputs              i32
	outputs               &RROutput
	name                  &char
	nassociatedproviders  i32
	associated_providers  &RRProvider
	associated_capability &u32
	nameLen               i32
}

pub type XRRProviderInfo = C.XRRProviderInfo

@[typedef]
pub struct C.XRRMonitorInfo {
pub mut:
	name      vx11.Atom
	primary   i32
	automatic i32
	noutput   i32
	x         i32
	y         i32
	width     i32
	height    i32
	mwidth    i32
	mheight   i32
	outputs   &RROutput
}

pub type XRRMonitorInfo = C.XRRMonitorInfo

fn C.XRRQueryExtension(&vx11.Display, &i32, &i32) i32
fn C.XRRQueryVersion(&vx11.Display, &i32, &i32) i32
fn C.XRRGetScreenInfo(&vx11.Display, vx11.Window) &XRRScreenConfiguration
fn C.XRRFreeScreenConfigInfo(&XRRScreenConfiguration)
fn C.XRRSetScreenConfig(&vx11.Display, &XRRScreenConfiguration, vx11.Drawable, i32, Rotation, vx11.Time) i32
fn C.XRRSetScreenConfigAndRate(&vx11.Display, &XRRScreenConfiguration, vx11.Drawable, i32, Rotation, i16, vx11.Time) i32
fn C.XRRConfigRotations(&XRRScreenConfiguration, &Rotation) Rotation
fn C.XRRConfigTimes(&XRRScreenConfiguration, &vx11.Time) vx11.Time
fn C.XRRConfigSizes(&XRRScreenConfiguration, &i32) &XRRScreenSize
fn C.XRRConfigRates(&XRRScreenConfiguration, i32, &i32) &i16
fn C.XRRConfigCurrentConfiguration(&XRRScreenConfiguration, &Rotation) SizeID
fn C.XRRConfigCurrentRate(&XRRScreenConfiguration) i16
fn C.XRRRootToScreen(&vx11.Display, vx11.Window) i32
fn C.XRRSelectInput(&vx11.Display, vx11.Window, i32)
fn C.XRRRotations(&vx11.Display, i32, &Rotation) Rotation
fn C.XRRSizes(&vx11.Display, i32, &i32) &XRRScreenSize
fn C.XRRRates(&vx11.Display, i32, i32, &i32) &i16
fn C.XRRTimes(&vx11.Display, i32, &vx11.Time) vx11.Time
fn C.XRRGetScreenSizeRange(&vx11.Display, vx11.Window, &i32, &i32, &i32, &i32) i32
fn C.XRRSetScreenSize(&vx11.Display, vx11.Window, i32, i32, i32, i32)
fn C.XRRGetScreenResources(&vx11.Display, vx11.Window) &XRRScreenResources
fn C.XRRFreeScreenResources(&XRRScreenResources)
fn C.XRRGetOutputInfo(&vx11.Display, &XRRScreenResources, RROutput) &XRROutputInfo
fn C.XRRFreeOutputInfo(&XRROutputInfo)
fn C.XRRListOutputProperties(&vx11.Display, RROutput, &i32) &vx11.Atom
fn C.XRRQueryOutputProperty(&vx11.Display, RROutput, vx11.Atom) &XRRPropertyInfo
fn C.XRRConfigureOutputProperty(&vx11.Display, RROutput, vx11.Atom, i32, i32, i32, &vx11.CLong)
fn C.XRRChangeOutputProperty(&vx11.Display, RROutput, vx11.Atom, vx11.Atom, i32, i32, &u8, i32)
fn C.XRRDeleteOutputProperty(&vx11.Display, RROutput, vx11.Atom)
fn C.XRRGetOutputProperty(&vx11.Display, RROutput, vx11.Atom, vx11.CLong, vx11.CLong, i32, i32, vx11.Atom, &vx11.Atom, &i32, &vx11.CULong, &vx11.CULong, &&u8) i32
fn C.XRRAllocModeInfo(&char, i32) &XRRModeInfo
fn C.XRRCreateMode(&vx11.Display, vx11.Window, &XRRModeInfo) RRMode
fn C.XRRDestroyMode(&vx11.Display, RRMode)
fn C.XRRAddOutputMode(&vx11.Display, RROutput, RRMode)
fn C.XRRDeleteOutputMode(&vx11.Display, RROutput, RRMode)
fn C.XRRFreeModeInfo(&XRRModeInfo)
fn C.XRRGetCrtcInfo(&vx11.Display, &XRRScreenResources, RRCrtc) &XRRCrtcInfo
fn C.XRRFreeCrtcInfo(&XRRCrtcInfo)
fn C.XRRSetCrtcConfig(&vx11.Display, &XRRScreenResources, RRCrtc, vx11.Time, i32, i32, RRMode, Rotation, &RROutput, i32) i32
fn C.XRRGetCrtcGammaSize(&vx11.Display, RRCrtc) i32
fn C.XRRGetCrtcGamma(&vx11.Display, RRCrtc) &XRRCrtcGamma
fn C.XRRAllocGamma(i32) &XRRCrtcGamma
fn C.XRRSetCrtcGamma(&vx11.Display, RRCrtc, &XRRCrtcGamma)
fn C.XRRFreeGamma(&XRRCrtcGamma)
fn C.XRRGetScreenResourcesCurrent(&vx11.Display, vx11.Window) &XRRScreenResources
fn C.XRRSetCrtcTransform(&vx11.Display, RRCrtc, &render.Transform, &char, &i32, i32)
fn C.XRRGetCrtcTransform(&vx11.Display, RRCrtc, &&XRRCrtcTransformAttributes) i32
fn C.XRRUpdateConfiguration(&vx11.XEvent) i32
fn C.XRRGetPanning(&vx11.Display, &XRRScreenResources, RRCrtc) &XRRPanning
fn C.XRRFreePanning(&XRRPanning)
fn C.XRRSetPanning(&vx11.Display, &XRRScreenResources, RRCrtc, &XRRPanning) i32
fn C.XRRSetOutputPrimary(&vx11.Display, vx11.Window, RROutput)
fn C.XRRGetOutputPrimary(&vx11.Display, vx11.Window) RROutput
fn C.XRRGetProviderResources(&vx11.Display, vx11.Window) &XRRProviderResources
fn C.XRRFreeProviderResources(&XRRProviderResources)
fn C.XRRGetProviderInfo(&vx11.Display, &XRRScreenResources, RRProvider) &XRRProviderInfo
fn C.XRRFreeProviderInfo(&XRRProviderInfo)
fn C.XRRSetProviderOutputSource(&vx11.Display, vx11.XID, vx11.XID) i32
fn C.XRRSetProviderOffloadSink(&vx11.Display, vx11.XID, vx11.XID) i32
fn C.XRRListProviderProperties(&vx11.Display, RRProvider, &i32) &vx11.Atom
fn C.XRRQueryProviderProperty(&vx11.Display, RRProvider, vx11.Atom) &XRRPropertyInfo
fn C.XRRConfigureProviderProperty(&vx11.Display, RRProvider, vx11.Atom, i32, i32, i32, &vx11.CLong)
fn C.XRRChangeProviderProperty(&vx11.Display, RRProvider, vx11.Atom, vx11.Atom, i32, i32, &u8, i32)
fn C.XRRDeleteProviderProperty(&vx11.Display, RRProvider, vx11.Atom)
fn C.XRRGetProviderProperty(&vx11.Display, RRProvider, vx11.Atom, vx11.CLong, vx11.CLong, i32, i32, vx11.Atom, &vx11.Atom, &i32, &vx11.CULong, &vx11.CULong, &&u8) i32
fn C.XRRAllocateMonitor(&vx11.Display, i32) &XRRMonitorInfo
fn C.XRRGetMonitors(&vx11.Display, vx11.Window, i32, &i32) &XRRMonitorInfo
fn C.XRRSetMonitor(&vx11.Display, vx11.Window, &XRRMonitorInfo)
fn C.XRRDeleteMonitor(&vx11.Display, vx11.Window, vx11.Atom)
fn C.XRRFreeMonitors(&XRRMonitorInfo)

// Version 1.0 and 1.1

pub fn query_extension(d &vx11.Display, event_base &i32, error_base &i32) i32 {
	return C.XRRQueryExtension(d, event_base, error_base)
}

pub fn query_version(d &vx11.Display, major &i32, minor &i32) i32 {
	return C.XRRQueryVersion(d, major, minor)
}

// Caller owns the configuration; release it with free_screen_config_info.
pub fn get_screen_info(d &vx11.Display, window vx11.Window) &XRRScreenConfiguration {
	return C.XRRGetScreenInfo(d, window)
}

pub fn free_screen_config_info(config &XRRScreenConfiguration) {
	C.XRRFreeScreenConfigInfo(config)
}

// Returns an RRSetConfig status code; set_config_success is 0.
pub fn set_screen_config(d &vx11.Display, config &XRRScreenConfiguration, draw vx11.Drawable, size_index i32, rotation Rotation, timestamp vx11.Time) i32 {
	return C.XRRSetScreenConfig(d, config, draw, size_index, rotation, timestamp)
}

// Returns an RRSetConfig status code; set_config_success is 0.
pub fn set_screen_config_and_rate(d &vx11.Display, config &XRRScreenConfiguration, draw vx11.Drawable, size_index i32, rotation Rotation, rate i16, timestamp vx11.Time) i32 {
	return C.XRRSetScreenConfigAndRate(d, config, draw, size_index, rotation, rate, timestamp)
}

pub fn config_rotations(config &XRRScreenConfiguration, current_rotation &Rotation) Rotation {
	return C.XRRConfigRotations(config, current_rotation)
}

pub fn config_times(config &XRRScreenConfiguration, config_timestamp &vx11.Time) vx11.Time {
	return C.XRRConfigTimes(config, config_timestamp)
}

// The returned array is borrowed from config and invalid after it is freed.
pub fn config_sizes(config &XRRScreenConfiguration, count &i32) &XRRScreenSize {
	return C.XRRConfigSizes(config, count)
}

// The returned array is borrowed from config and invalid after it is freed.
pub fn config_rates(config &XRRScreenConfiguration, size_id i32, count &i32) &i16 {
	return C.XRRConfigRates(config, size_id, count)
}

pub fn config_current_configuration(config &XRRScreenConfiguration, rotation &Rotation) SizeID {
	return C.XRRConfigCurrentConfiguration(config, rotation)
}

pub fn config_current_rate(config &XRRScreenConfiguration) i16 {
	return C.XRRConfigCurrentRate(config)
}

// Returns -1 when root is not a root window of d.
pub fn root_to_screen(d &vx11.Display, root vx11.Window) i32 {
	return C.XRRRootToScreen(d, root)
}

pub fn select_input(d &vx11.Display, window vx11.Window, mask i32) {
	C.XRRSelectInput(d, window, mask)
}

pub fn rotations(d &vx11.Display, screen i32, current_rotation &Rotation) Rotation {
	return C.XRRRotations(d, screen, current_rotation)
}

// The returned array is cached by libXrandr; do not free it. A later screen
// query on the same display may replace it.
pub fn sizes(d &vx11.Display, screen i32, count &i32) &XRRScreenSize {
	return C.XRRSizes(d, screen, count)
}

// The returned array is cached by libXrandr; do not free it. A later screen
// query on the same display may replace it.
pub fn rates(d &vx11.Display, screen i32, size_id i32, count &i32) &i16 {
	return C.XRRRates(d, screen, size_id, count)
}

pub fn times(d &vx11.Display, screen i32, config_timestamp &vx11.Time) vx11.Time {
	return C.XRRTimes(d, screen, config_timestamp)
}

// Version 1.2

pub fn get_screen_size_range(d &vx11.Display, window vx11.Window, min_width &i32, min_height &i32, max_width &i32, max_height &i32) i32 {
	return C.XRRGetScreenSizeRange(d, window, min_width, min_height, max_width, max_height)
}

pub fn set_screen_size(d &vx11.Display, window vx11.Window, width i32, height i32, mm_width i32, mm_height i32) {
	C.XRRSetScreenSize(d, window, width, height, mm_width, mm_height)
}

// Probes hardware and may block. Release with free_screen_resources.
pub fn get_screen_resources(d &vx11.Display, window vx11.Window) &XRRScreenResources {
	return C.XRRGetScreenResources(d, window)
}

pub fn free_screen_resources(resources &XRRScreenResources) {
	C.XRRFreeScreenResources(resources)
}

// resources supplies the configuration timestamp. Release with free_output_info.
pub fn get_output_info(d &vx11.Display, resources &XRRScreenResources, output RROutput) &XRROutputInfo {
	return C.XRRGetOutputInfo(d, resources, output)
}

pub fn free_output_info(info &XRROutputInfo) {
	C.XRRFreeOutputInfo(info)
}

// The returned atom array belongs to the caller; release it with vx11.free.
pub fn list_output_properties(d &vx11.Display, output RROutput, count &i32) &vx11.Atom {
	return C.XRRListOutputProperties(d, output, count)
}

// The returned info belongs to the caller; release it with vx11.free.
pub fn query_output_property(d &vx11.Display, output RROutput, property vx11.Atom) &XRRPropertyInfo {
	return C.XRRQueryOutputProperty(d, output, property)
}

pub fn configure_output_property(d &vx11.Display, output RROutput, property vx11.Atom, pending i32, range i32, count i32, values &vx11.CLong) {
	C.XRRConfigureOutputProperty(d, output, property, pending, range, count, values)
}

// Format 32 data uses C long slots, as with XChangeProperty.
pub fn change_output_property(d &vx11.Display, output RROutput, property vx11.Atom, typ vx11.Atom, format i32, mode i32, data &u8, count i32) {
	C.XRRChangeOutputProperty(d, output, property, typ, format, mode, data, count)
}

pub fn delete_output_property(d &vx11.Display, output RROutput, property vx11.Atom) {
	C.XRRDeleteOutputProperty(d, output, property)
}

// Returns Success (0) or an X error code. Release *prop with vx11.free.
pub fn get_output_property(d &vx11.Display, output RROutput, property vx11.Atom, offset vx11.CLong, length vx11.CLong, delete i32, pending i32, req_type vx11.Atom, actual_type &vx11.Atom, actual_format &i32, count &vx11.CULong, bytes_after &vx11.CULong, prop &&u8) i32 {
	return C.XRRGetOutputProperty(d, output, property, offset, length, delete, pending, req_type, actual_type, actual_format, count, bytes_after, prop)
}

// Allocates name storage after the struct. Release with free_mode_info.
pub fn alloc_mode_info(name &char, name_length i32) &XRRModeInfo {
	return C.XRRAllocModeInfo(name, name_length)
}

// Returns the new mode, or 0. The server owns the mode until destroy_mode.
pub fn create_mode(d &vx11.Display, window vx11.Window, mode_info &XRRModeInfo) RRMode {
	return C.XRRCreateMode(d, window, mode_info)
}

pub fn destroy_mode(d &vx11.Display, mode RRMode) {
	C.XRRDestroyMode(d, mode)
}

pub fn add_output_mode(d &vx11.Display, output RROutput, mode RRMode) {
	C.XRRAddOutputMode(d, output, mode)
}

pub fn delete_output_mode(d &vx11.Display, output RROutput, mode RRMode) {
	C.XRRDeleteOutputMode(d, output, mode)
}

pub fn free_mode_info(mode_info &XRRModeInfo) {
	C.XRRFreeModeInfo(mode_info)
}

// resources supplies the configuration timestamp. Release with free_crtc_info.
pub fn get_crtc_info(d &vx11.Display, resources &XRRScreenResources, crtc RRCrtc) &XRRCrtcInfo {
	return C.XRRGetCrtcInfo(d, resources, crtc)
}

pub fn free_crtc_info(info &XRRCrtcInfo) {
	C.XRRFreeCrtcInfo(info)
}

// Returns an RRSetConfig status code; set_config_success is 0. mode 0 with no
// outputs disables the CRTC.
pub fn set_crtc_config(d &vx11.Display, resources &XRRScreenResources, crtc RRCrtc, timestamp vx11.Time, x i32, y i32, mode RRMode, rotation Rotation, outputs &RROutput, count i32) i32 {
	return C.XRRSetCrtcConfig(d, resources, crtc, timestamp, x, y, mode, rotation, outputs, count)
}

pub fn get_crtc_gamma_size(d &vx11.Display, crtc RRCrtc) i32 {
	return C.XRRGetCrtcGammaSize(d, crtc)
}

// Release with free_gamma.
pub fn get_crtc_gamma(d &vx11.Display, crtc RRCrtc) &XRRCrtcGamma {
	return C.XRRGetCrtcGamma(d, crtc)
}

// Allocates channel storage after the struct. Release with free_gamma.
pub fn alloc_gamma(size i32) &XRRCrtcGamma {
	return C.XRRAllocGamma(size)
}

pub fn set_crtc_gamma(d &vx11.Display, crtc RRCrtc, gamma &XRRCrtcGamma) {
	C.XRRSetCrtcGamma(d, crtc, gamma)
}

pub fn free_gamma(gamma &XRRCrtcGamma) {
	C.XRRFreeGamma(gamma)
}

// Version 1.3

// Does not probe hardware. Release with free_screen_resources.
pub fn get_screen_resources_current(d &vx11.Display, window vx11.Window) &XRRScreenResources {
	return C.XRRGetScreenResourcesCurrent(d, window)
}

// The transform becomes pending and applies with the next set_crtc_config.
pub fn set_crtc_transform(d &vx11.Display, crtc RRCrtc, transform &render.Transform, filter &char, params &i32, count i32) {
	C.XRRSetCrtcTransform(d, crtc, transform, filter, params, count)
}

// Returns nonzero on success. Release *attributes with vx11.free.
pub fn get_crtc_transform(d &vx11.Display, crtc RRCrtc, attributes &&XRRCrtcTransformAttributes) i32 {
	return C.XRRGetCrtcTransform(d, crtc, attributes)
}

// Updates Xlib's cached screen size from a RandR screen change or root
// ConfigureNotify event. Returns 1 when the event was handled.
pub fn update_configuration(event &vx11.XEvent) i32 {
	return C.XRRUpdateConfiguration(event)
}

// Release with free_panning.
pub fn get_panning(d &vx11.Display, resources &XRRScreenResources, crtc RRCrtc) &XRRPanning {
	return C.XRRGetPanning(d, resources, crtc)
}

pub fn free_panning(panning &XRRPanning) {
	C.XRRFreePanning(panning)
}

// Returns an RRSetConfig status code; set_config_success is 0.
pub fn set_panning(d &vx11.Display, resources &XRRScreenResources, crtc RRCrtc, panning &XRRPanning) i32 {
	return C.XRRSetPanning(d, resources, crtc, panning)
}

pub fn set_output_primary(d &vx11.Display, window vx11.Window, output RROutput) {
	C.XRRSetOutputPrimary(d, window, output)
}

pub fn get_output_primary(d &vx11.Display, window vx11.Window) RROutput {
	return C.XRRGetOutputPrimary(d, window)
}

// Version 1.4

// Release with free_provider_resources.
pub fn get_provider_resources(d &vx11.Display, window vx11.Window) &XRRProviderResources {
	return C.XRRGetProviderResources(d, window)
}

pub fn free_provider_resources(resources &XRRProviderResources) {
	C.XRRFreeProviderResources(resources)
}

// resources supplies the configuration timestamp. Release with free_provider_info.
pub fn get_provider_info(d &vx11.Display, resources &XRRScreenResources, provider RRProvider) &XRRProviderInfo {
	return C.XRRGetProviderInfo(d, resources, provider)
}

pub fn free_provider_info(info &XRRProviderInfo) {
	C.XRRFreeProviderInfo(info)
}

// libXrandr always returns 0; failures are reported as X errors.
pub fn set_provider_output_source(d &vx11.Display, provider vx11.XID, source_provider vx11.XID) i32 {
	return C.XRRSetProviderOutputSource(d, provider, source_provider)
}

// libXrandr always returns 0; failures are reported as X errors.
pub fn set_provider_offload_sink(d &vx11.Display, provider vx11.XID, sink_provider vx11.XID) i32 {
	return C.XRRSetProviderOffloadSink(d, provider, sink_provider)
}

// The returned atom array belongs to the caller; release it with vx11.free.
pub fn list_provider_properties(d &vx11.Display, provider RRProvider, count &i32) &vx11.Atom {
	return C.XRRListProviderProperties(d, provider, count)
}

// The returned info belongs to the caller; release it with vx11.free.
pub fn query_provider_property(d &vx11.Display, provider RRProvider, property vx11.Atom) &XRRPropertyInfo {
	return C.XRRQueryProviderProperty(d, provider, property)
}

pub fn configure_provider_property(d &vx11.Display, provider RRProvider, property vx11.Atom, pending i32, range i32, count i32, values &vx11.CLong) {
	C.XRRConfigureProviderProperty(d, provider, property, pending, range, count, values)
}

// Format 32 data uses C long slots, as with XChangeProperty.
pub fn change_provider_property(d &vx11.Display, provider RRProvider, property vx11.Atom, typ vx11.Atom, format i32, mode i32, data &u8, count i32) {
	C.XRRChangeProviderProperty(d, provider, property, typ, format, mode, data, count)
}

pub fn delete_provider_property(d &vx11.Display, provider RRProvider, property vx11.Atom) {
	C.XRRDeleteProviderProperty(d, provider, property)
}

// Returns Success (0) or an X error code. Release *prop with vx11.free.
pub fn get_provider_property(d &vx11.Display, provider RRProvider, property vx11.Atom, offset vx11.CLong, length vx11.CLong, delete i32, pending i32, req_type vx11.Atom, actual_type &vx11.Atom, actual_format &i32, count &vx11.CULong, bytes_after &vx11.CULong, prop &&u8) i32 {
	return C.XRRGetProviderProperty(d, provider, property, offset, length, delete, pending, req_type, actual_type, actual_format, count, bytes_after, prop)
}

// Version 1.5

// Allocates output storage after the struct. Release with free_monitors.
pub fn allocate_monitor(d &vx11.Display, output_count i32) &XRRMonitorInfo {
	return C.XRRAllocateMonitor(d, output_count)
}

// Sets *count to -1 on failure; an empty list is NULL with *count 0.
// Release a non-NULL result with free_monitors.
pub fn get_monitors(d &vx11.Display, window vx11.Window, get_active i32, count &i32) &XRRMonitorInfo {
	return C.XRRGetMonitors(d, window, get_active, count)
}

// libXrandr always sends automatic as false.
pub fn set_monitor(d &vx11.Display, window vx11.Window, monitor &XRRMonitorInfo) {
	C.XRRSetMonitor(d, window, monitor)
}

pub fn delete_monitor(d &vx11.Display, window vx11.Window, name vx11.Atom) {
	C.XRRDeleteMonitor(d, window, name)
}

pub fn free_monitors(monitors &XRRMonitorInfo) {
	C.XRRFreeMonitors(monitors)
}
