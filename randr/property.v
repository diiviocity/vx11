// Output (RandR 1.2) and provider (RandR 1.4) properties. Values are V copies.
module randr

import vx11

enum Owner {
	output
	provider
}

// PropertyInfo describes a property's valid values. With range, values holds
// the inclusive minimum and maximum; otherwise it lists the allowed values, and
// an empty list allows any value. immutable properties are server-controlled.
pub struct PropertyInfo {
pub:
	pending   bool
	range     bool
	immutable bool
	values    []i32
}

fn (e &Extension) owner_display(owner Owner) !&vx11.Display {
	if owner == .output {
		e.require(1, 2, 'output properties')!
	} else {
		e.require(1, 4, 'provider properties')!
	}
	return e.connection.raw()
}

fn (e &Extension) list_properties(owner Owner, id vx11.XID) ![]vx11.Atom {
	d := e.owner_display(owner)!
	mut count := i32(0)
	p := if owner == .output {
		list_output_properties(d, RROutput(id), &count)
	} else {
		list_provider_properties(d, RRProvider(id), &count)
	}
	defer { if p != unsafe { nil } { vx11.free(p) } }
	return copy_list(p, count)!
}

// Querying a missing property raises BadName, so callers check this first.
fn (e &Extension) has_property(owner Owner, id vx11.XID, property vx11.Atom) !bool {
	if property == 0 { return error('invalid property atom') }
	return property in e.list_properties(owner, id)!
}

fn (e &Extension) query_property(owner Owner, id vx11.XID, property vx11.Atom) !PropertyInfo {
	d := e.owner_display(owner)!
	p := if owner == .output {
		query_output_property(d, RROutput(id), property)
	} else {
		query_provider_property(d, RRProvider(id), property)
	}
	if p == unsafe { nil } { return error('cannot query property information') }
	defer { vx11.free(p) }
	values := copy_list(p.values, p.num_values)!
	return PropertyInfo{ pending: p.pending != 0, range: p.range != 0, immutable: p.immutable != 0, values: values.map(i32(it)) }
}

fn (e &Extension) property_info(owner Owner, id vx11.XID, property vx11.Atom) !PropertyInfo {
	if !e.has_property(owner, id, property)! { return error('property does not exist') }
	return e.query_property(owner, id, property)!
}

// get_property copies up to 16 MiB, like WindowHandle.property.
fn (e &Extension) get_property(owner Owner, id vx11.XID, property vx11.Atom, pending bool) !vx11.Property {
	if property == 0 { return error('invalid property atom') }
	d := e.owner_display(owner)!
	mut typ := vx11.Atom(0)
	mut format := i32(0)
	mut count := vx11.CULong(0)
	mut remaining := vx11.CULong(0)
	mut data := unsafe { &u8(nil) }
	status := if owner == .output {
		get_output_property(d, RROutput(id), property, 0, 4 * 1024 * 1024, 0, i32(pending), 0, &typ, &format, &count, &remaining, &data)
	} else {
		get_provider_property(d, RRProvider(id), property, 0, 4 * 1024 * 1024, 0, i32(pending), 0, &typ, &format, &count, &remaining, &data)
	}
	defer { if data != unsafe { nil } { vx11.free(data) } }
	if status != 0 { return error('cannot read RandR property: X error ${status}') }
	if typ == 0 { return error('property does not exist') }
	if remaining != 0 { return error('property exceeds 16 MiB convenience limit') }
	mut bytes := []u8{}
	mut shorts := []u16{}
	mut words := []u32{}
	match format {
		8 {
			for i in 0 .. int(count) { bytes << unsafe { data[i] } }
		}
		16 {
			p := unsafe { &u16(data) }
			for i in 0 .. int(count) { shorts << unsafe { p[i] } }
		}
		32 {
			p := unsafe { &vx11.CULong(data) }
			for i in 0 .. int(count) { words << u32(unsafe { p[i] }) }
		}
		else { return error('unexpected property format ${format}') }
	}
	return vx11.Property{ typ: typ, format: int(format), bytes: bytes, shorts: shorts, words: words }
}

fn (e &Extension) change_property(owner Owner, id vx11.XID, property vx11.Atom, typ vx11.Atom, format int, data voidptr, count int) ! {
	if property == 0 || typ == 0 { return error('property and type atoms are required') }
	if count > 0x7fffffff / 4 { return error('property is too large') }
	d := e.owner_display(owner)!
	if owner == .output {
		change_output_property(d, RROutput(id), property, typ, i32(format), vx11.prop_mode_replace, data, i32(count))
	} else {
		change_provider_property(d, RRProvider(id), property, typ, i32(format), vx11.prop_mode_replace, data, i32(count))
	}
}

fn (e &Extension) configure_property(owner Owner, id vx11.XID, property vx11.Atom, pending bool, range bool, values []i32) ! {
	if range && (values.len != 2 || values[0] > values[1]) {
		return error('a range property needs exactly a minimum and maximum')
	}
	if values.len > 0xffff { return error('too many valid values') }
	if e.has_property(owner, id, property)! && e.query_property(owner, id, property)!.immutable {
		return error('property is immutable')
	}
	d := e.owner_display(owner)!
	longs := values.map(vx11.CLong(it))
	data := if longs.len == 0 { unsafe { &vx11.CLong(nil) } } else { unsafe { &vx11.CLong(longs.data) } }
	if owner == .output {
		configure_output_property(d, RROutput(id), property, i32(pending), i32(range), i32(longs.len), data)
	} else {
		configure_provider_property(d, RRProvider(id), property, i32(pending), i32(range), i32(longs.len), data)
	}
}

// delete_property ignores missing properties and rejects immutable ones.
fn (e &Extension) delete_property(owner Owner, id vx11.XID, property vx11.Atom) ! {
	if !e.has_property(owner, id, property)! { return }
	if e.query_property(owner, id, property)!.immutable { return error('property is immutable') }
	d := e.owner_display(owner)!
	if owner == .output {
		delete_output_property(d, RROutput(id), property)
	} else {
		delete_provider_property(d, RRProvider(id), property)
	}
}

// Output and provider IDs must come from a current snapshot; stale IDs raise
// asynchronous X errors.

pub fn (e &Extension) output_properties(output RROutput) ![]vx11.Atom {
	return e.list_properties(.output, output)
}

pub fn (e &Extension) output_property_info(output RROutput, property vx11.Atom) !PropertyInfo {
	return e.property_info(.output, output, property)
}

// output_property reads the current value, or the pending value when pending
// is true and the property has one.
pub fn (e &Extension) output_property(output RROutput, property vx11.Atom, pending bool) !vx11.Property {
	return e.get_property(.output, output, property, pending)
}

pub fn (e &Extension) set_output_property_bytes(output RROutput, property vx11.Atom, typ vx11.Atom, data []u8) ! {
	e.change_property(.output, output, property, typ, 8, data.data, data.len)!
}

pub fn (e &Extension) set_output_property_shorts(output RROutput, property vx11.Atom, typ vx11.Atom, data []u16) ! {
	e.change_property(.output, output, property, typ, 16, data.data, data.len)!
}

// Words are sent as 32-bit values; cast signed INTEGER values through u32.
pub fn (e &Extension) set_output_property_words(output RROutput, property vx11.Atom, typ vx11.Atom, data []u32) ! {
	longs := data.map(vx11.CULong(it))
	e.change_property(.output, output, property, typ, 32, longs.data, longs.len)!
}

// configure_output_property creates the property if needed and sets its
// valid values. pending properties apply on the next set_crtc.
pub fn (e &Extension) configure_output_property(output RROutput, property vx11.Atom, pending bool, range bool, values []i32) ! {
	e.configure_property(.output, output, property, pending, range, values)!
}

pub fn (e &Extension) delete_output_property(output RROutput, property vx11.Atom) ! {
	e.delete_property(.output, output, property)!
}

pub fn (e &Extension) provider_properties(provider RRProvider) ![]vx11.Atom {
	return e.list_properties(.provider, provider)
}

pub fn (e &Extension) provider_property_info(provider RRProvider, property vx11.Atom) !PropertyInfo {
	return e.property_info(.provider, provider, property)
}

pub fn (e &Extension) provider_property(provider RRProvider, property vx11.Atom, pending bool) !vx11.Property {
	return e.get_property(.provider, provider, property, pending)
}

pub fn (e &Extension) set_provider_property_bytes(provider RRProvider, property vx11.Atom, typ vx11.Atom, data []u8) ! {
	e.change_property(.provider, provider, property, typ, 8, data.data, data.len)!
}

pub fn (e &Extension) set_provider_property_shorts(provider RRProvider, property vx11.Atom, typ vx11.Atom, data []u16) ! {
	e.change_property(.provider, provider, property, typ, 16, data.data, data.len)!
}

pub fn (e &Extension) set_provider_property_words(provider RRProvider, property vx11.Atom, typ vx11.Atom, data []u32) ! {
	longs := data.map(vx11.CULong(it))
	e.change_property(.provider, provider, property, typ, 32, longs.data, longs.len)!
}

pub fn (e &Extension) configure_provider_property(provider RRProvider, property vx11.Atom, pending bool, range bool, values []i32) ! {
	e.configure_property(.provider, provider, property, pending, range, values)!
}

pub fn (e &Extension) delete_provider_property(provider RRProvider, property vx11.Atom) ! {
	e.delete_property(.provider, provider, property)!
}
