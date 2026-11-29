module fontconfig

import math

fn test_patterns_charset_and_owned_copies() {
	mut pattern := parse('monospace:pixelsize=20')!
	defer { pattern.close() }
	assert pattern.string_value(family)! == 'monospace'
	pattern.set_integer(weight, weight_bold)!
	pattern.set_double(pixel_size, 22)!
	pattern.set_bool(antialias, true)!
	assert pattern.integer(weight)! == weight_bold
	assert pattern.double_value(pixel_size)! == 22
	mut chars := charset_for([`A`, `Ω`])!
	assert chars.contains(`Ω`)!
	pattern.set_charset(chars)!
	chars.close()
	chars.close()
	mut matched := pattern.match_font()!
	assert matched.string_value(file)!.len > 0
	name := matched.string_value(family)!
	matched.close()
	assert name.len > 0
	mut set := pattern.sorted_fonts()!
	assert set.len()! > 0
	mut first := set.pattern(0)!
	set.close()
	assert first.string_value(file)!.len > 0
	first.close()
	mut copy := pattern.copy()!
	raw := copy.release()!
	pattern_destroy(raw)
	mut closed := false
	copy.raw() or { closed = true }
	assert closed
	pattern.close()
	pattern.close()
	mut rejected := false
	pattern.description() or { rejected = true }
	assert rejected
}

fn test_invalid_strings_and_unicode() {
	mut rejected := false
	parse('mono\x00space') or { rejected = true }
	assert rejected
	mut set := charset_for([]rune{})!
	defer { set.close() }
	mut bad_scalar := false
	set.add(rune(0xd800)) or { bad_scalar = true }
	assert bad_scalar
}

fn test_generated_constants() {
	assert version == major * 10000 + minor * 100 + revision
	assert charset_done == u32(0xffffffff)
	assert type_unknown == -1 && type_void == 0 && type_range == 9
	assert value_binding_end == 2147483647
	assert weight_bold == 200 && mono == spacing_mono && family == 'family'
	assert cache_suffix == '.cache-' + cache_version
	assert lang_different_territory == lang_different_country
}

fn test_values_bindings_and_enum_adapters() {
	mut p := new_pattern()!
	defer { p.close() }
	raw := p.raw()!
	mut weak := FcValue{
		@type: type_integer
	}
	weak.u.i = 7
	assert pattern_add_weak(raw, c'weight', weak, fc_false) != 0
	mut strong := FcValue{
		@type: type_double
	}
	strong.u.d = 12.5
	assert pattern_add(raw, c'pixelsize', strong, fc_false) != 0
	mut got := FcValue{}
	mut binding := FcValueBinding(-1)
	assert pattern_get_with_binding(raw, c'weight', 0, &got, &binding) == result_match
	assert binding == value_binding_weak && got.@type == type_integer && unsafe { got.u.i } == 7
	assert pattern_get_with_binding(raw, c'pixelsize', 0, &got, &binding) == result_match
	assert binding == value_binding_strong && unsafe { got.u.d } == 12.5
	assert pattern_get_with_binding(raw, c'family', 0, &got, &binding) == result_no_match
	mut iter := FcPatternIter{}
	assert pattern_find_iter(raw, &iter, c'weight') != 0
	assert pattern_iter_value_count(raw, &iter) == 1
	binding = -1
	assert pattern_iter_get_value(raw, &iter, 0, &got, &binding) == result_match
	assert binding == value_binding_weak
	mut text := FcValue{
		@type: type_string
	}
	text.u.s = c'Sans'
	saved := value_save(text)
	assert value_equal(text, saved) != 0
	value_destroy(saved)
}

fn count_destroy(data voidptr) {
	unsafe {
		*(&int(data)) += 1
	}
}

fn accept_font(_ &FcPattern, _ voidptr) FcBool { return fc_true }

fn test_font_set_filter_callbacks() {
	config := config_create()
	assert config != unsafe { nil }
	mut destroyed := 0
	config_set_font_set_filter(config, accept_font, count_destroy, &destroyed)
	config_destroy(config)
	assert destroyed == 1
}

fn test_pattern_objects_strings_format_and_matrix() {
	mut p := parse('DejaVu Sans,monospace:pixelsize=12:weight=200')!
	defer { p.close() }
	assert p.strings(family)! == ['DejaVu Sans', 'monospace']
	assert p.strings(style)!.len == 0
	objects := p.objects()!
	assert family in objects && pixel_size in objects && weight in objects
	assert p.format('%{family[0]}/%{weight}')! == 'DejaVu Sans/200'
	mut q := p.copy()!
	defer { q.close() }
	assert p.equal(q)! && p.hash()! == q.hash()!
	assert q.delete(weight)! && !q.delete(weight)!
	assert !p.equal(q)!
	p.set_matrix(FcMatrix{ xx: 1, xy: 0.25, yy: 1 })!
	m := p.matrix()!
	assert m.xy == 0.25 && m.yy == 1 && m.yx == 0
	assert identity_matrix().xx == 1 && identity_matrix().xy == 0
	mut missing := false
	q.matrix() or { missing = true }
	assert missing
	huge := math.inf(1)
	mut infinite := false
	p.set_matrix(FcMatrix{ xx: huge }) or { infinite = true }
	assert infinite
}

fn test_charset_arithmetic() {
	mut ab := charset_for([`a`, `b`])!
	mut bc := charset_for([`b`, `c`])!
	mut ba := charset_for([`b`, `a`])!
	mut all := ab.union_with(bc)!
	mut common := ab.intersection(bc)!
	mut only_a := ab.difference(bc)!
	assert ab.count()! == 2 && all.count()! == 3 && common.count()! == 1
	assert common.contains(`b`)! && only_a.contains(`a`)! && !only_a.contains(`b`)!
	assert common.is_subset_of(ab)! && !ab.is_subset_of(bc)!
	assert ab.equal(ba)! && !ab.equal(bc)!
	mut sets := [ab, bc, ba, all, common, only_a]
	for mut set in sets {
		set.close()
	}
	mut closed := false
	ab.count() or { closed = true }
	assert closed
}

fn test_listing_languages_and_app_fonts() {
	mut everything := new_pattern()!
	defer { everything.close() }
	mut fonts := list_fonts(everything, [family, file])!
	assert fonts.len()! > 0
	mut first := fonts.pattern(0)!
	fonts.close()
	assert first.objects()!.all(it == family || it == file)
	path := first.string_value(file)!
	first.close()
	mut request := parse('sans')!
	mut matched := request.match_font()!
	request.close()
	mut chars := matched.charset()!
	assert chars.contains(`A`)! && chars.count()! > 26
	chars.close()
	assert matched.languages()!.len > 0
	assert matched.supports_language('en')!
	assert !matched.supports_language('zz')!
	matched.close()
	add_font_file(path)!
	added := config_get_fonts(unsafe { nil }, set_application)
	assert added != unsafe { nil } && added.nfont >= 1
	clear_app_fonts()!
	mut bad_file := false
	add_font_file('/nonexistent/vx11-font.ttf') or { bad_file = true }
	assert bad_file
	assert font_dirs()!.len > 0
	assert config_files()!.len > 0
	cache_dirs()!
	assert 'en' in known_languages()!
	assert 'en' in default_languages()!
	assert normalize_language('en_US.UTF-8')! == 'en'
	assert normalize_language('xx_YY')! == 'xx-yy'
	mut empty := false
	normalize_language('') or { empty = true }
	assert empty
}
