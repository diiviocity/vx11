module fontconfig

import math

fn valid_text(text string) ! {
	if text.contains('\x00') { return error('Fontconfig strings cannot contain NUL') }
}

pub fn initialize() ! { if fontconfig_init() == 0 { return error('cannot initialize Fontconfig') } }

// Pattern owns a Fontconfig reference. raw() is borrowed; close is idempotent.
@[heap; noinit]
pub struct Pattern {
mut:
	handle &FcPattern = unsafe { nil }
}

pub fn parse(name string) !&Pattern {
	valid_text(name)!
	initialize()!
	p := name_parse(name.str)
	if p == unsafe { nil } { return error('cannot parse font pattern') }
	return &Pattern{ handle: p }
}

pub fn new_pattern() !&Pattern {
	initialize()!
	p := pattern_create()
	if p == unsafe { nil } { return error('cannot allocate font pattern') }
	return &Pattern{ handle: p }
}

// copy_pattern retains no borrowed pointer from its caller.
pub fn copy_pattern(pattern &FcPattern) !&Pattern {
	p := pattern_duplicate(pattern)
	if p == unsafe { nil } { return error('cannot copy font pattern') }
	return &Pattern{ handle: p }
}

pub fn (p &Pattern) raw() !&FcPattern {
	if p.handle == unsafe { nil } { return error('font pattern is closed') }
	return p.handle
}

pub fn (mut p Pattern) close() {
	if p.handle != unsafe { nil } {
		pattern_destroy(p.handle)
		p.handle = unsafe { nil }
	}
}

pub fn (p &Pattern) copy() !&Pattern { return copy_pattern(p.raw()!) }

pub fn (p &Pattern) description() !string {
	text := name_unparse(p.raw()!)
	if text == unsafe { nil } { return error('cannot format font pattern') }
	defer { str_free(text) }
	return unsafe { text.vstring().clone() }
}

pub fn (p &Pattern) string_value(object string) !string {
	valid_text(object)!
	mut value := unsafe { &u8(nil) }
	if pattern_get_string(p.raw()!, &char(object.str), 0, &value) != result_match {
		return error('missing string property: ${object}')
	}
	return unsafe { value.vstring().clone() }
}

pub fn (p &Pattern) integer(object string) !int {
	valid_text(object)!
	mut value := i32(0)
	if pattern_get_integer(p.raw()!, &char(object.str), 0, &value) != result_match {
		return error('missing integer property: ${object}')
	}
	return int(value)
}

pub fn (p &Pattern) double_value(object string) !f64 {
	valid_text(object)!
	mut value := f64(0)
	if pattern_get_double(p.raw()!, &char(object.str), 0, &value) != result_match {
		return error('missing double property: ${object}')
	}
	return value
}

pub fn (p &Pattern) set_string(object string, value string) ! {
	valid_text(object)!
	valid_text(value)!
	raw := p.raw()!
	pattern_del(raw, &char(object.str))
	if pattern_add_string(raw, &char(object.str), value.str) == 0 {
		return error('cannot set font string')
	}
}

pub fn (p &Pattern) set_integer(object string, value int) ! {
	valid_text(object)!
	if value < -2147483648 || value > 2147483647 { return error('integer exceeds C int range') }
	raw := p.raw()!
	pattern_del(raw, &char(object.str))
	if pattern_add_integer(raw, &char(object.str), i32(value)) == 0 {
		return error('cannot set font integer')
	}
}

pub fn (p &Pattern) set_double(object string, value f64) ! {
	valid_text(object)!
	if math.is_nan(value) || math.is_inf(value, 0) { return error('font property must be finite') }
	raw := p.raw()!
	pattern_del(raw, &char(object.str))
	if pattern_add_double(raw, &char(object.str), value) == 0 {
		return error('cannot set font double')
	}
}

pub fn (p &Pattern) set_bool(object string, value bool) ! {
	valid_text(object)!
	raw := p.raw()!
	pattern_del(raw, &char(object.str))
	if pattern_add_bool(raw, &char(object.str), i32(value)) == 0 {
		return error('cannot set font boolean')
	}
}

// match_font works on a copy; substitutions do not mutate the request pattern.
pub fn (p &Pattern) match_font() !&Pattern {
	mut request := p.copy()!
	defer { request.close() }
	raw := request.raw()!
	if config_substitute(unsafe { nil }, raw, match_pattern) == 0 {
		return error('font substitution failed')
	}
	default_substitute(raw)
	mut result := FcResult(result_no_match)
	matched := font_match(unsafe { nil }, raw, &result)
	if matched == unsafe { nil } { return error('no matching font') }
	return &Pattern{ handle: matched }
}

@[heap; noinit]
pub struct Charset {
mut:
	handle &FcCharSet = unsafe { nil }
}

pub fn charset_for(runes []rune) !&Charset {
	p := char_set_create()
	if p == unsafe { nil } { return error('cannot allocate charset') }
	mut set := &Charset{ handle: p }
	for r in runes {
		set.add(r) or {
			set.close()
			return err
		}
	}
	return set
}

pub fn (set &Charset) raw() !&FcCharSet {
	if set.handle == unsafe { nil } { return error('charset is closed') }
	return set.handle
}

pub fn (mut set Charset) close() {
	if set.handle != unsafe { nil } {
		char_set_destroy(set.handle)
		set.handle = unsafe { nil }
	}
}

pub fn (set &Charset) add(r rune) ! {
	if r < 0 || r > 0x10ffff || (r >= 0xd800 && r <= 0xdfff) {
		return error('invalid Unicode scalar')
	}
	if char_set_add_char(set.raw()!, u32(r)) == 0 { return error('cannot add Unicode character') }
}

pub fn (set &Charset) contains(r rune) !bool { return char_set_has_char(set.raw()!, u32(r)) != 0 }

pub fn (p &Pattern) set_charset(set &Charset) ! {
	raw := p.raw()!
	chars := set.raw()!
	pattern_del(raw, c'charset')
	if pattern_add_char_set(raw, c'charset', chars) == 0 { return error('cannot set charset') }
}

@[heap; noinit]
pub struct FontSet {
mut:
	handle &FcFontSet = unsafe { nil }
}

pub fn (p &Pattern) sorted_fonts() !&FontSet {
	mut request := p.copy()!
	defer { request.close() }
	raw := request.raw()!
	if config_substitute(unsafe { nil }, raw, match_pattern) == 0 {
		return error('font substitution failed')
	}
	default_substitute(raw)
	mut result := FcResult(result_no_match)
	fonts := font_sort(unsafe { nil }, raw, 0, unsafe { nil }, &result)
	if fonts == unsafe { nil } { return error('font sorting failed') }
	return &FontSet{ handle: fonts }
}

pub fn (set &FontSet) len() !int {
	if set.handle == unsafe { nil } { return error('font set is closed') }
	return int(set.handle.nfont)
}

// Each returned pattern is an independent copy, owned by the caller.
pub fn (set &FontSet) pattern(index int) !&Pattern {
	count := set.len()!
	if index < 0 || index >= count { return error('font index is out of range') }
	return copy_pattern(unsafe { set.handle.fonts[index] })
}

pub fn (mut set FontSet) close() {
	if set.handle != unsafe { nil } {
		font_set_destroy(set.handle)
		set.handle = unsafe { nil }
	}
}

// release transfers this owned reference to a consuming C API, closing the wrapper.
pub fn (mut p Pattern) release() !&FcPattern {
	raw := p.raw()!
	p.handle = unsafe { nil }
	return raw
}

// Strings, lists and languages

// str_list copies and releases an owned FcStrList; NULL is an empty list.
fn str_list(list &FcStrList) []string {
	if list == unsafe { nil } { return [] }
	defer { str_list_done(list) }
	mut result := []string{}
	for {
		s := str_list_next(list)
		if s == unsafe { nil } { break }
		result << unsafe { s.vstring().clone() }
	}
	return result
}

// str_set copies and destroys an owned FcStrSet.
fn str_set(set &FcStrSet) ![]string {
	if set == unsafe { nil } { return error('cannot allocate Fontconfig string set') }
	defer { str_set_destroy(set) }
	list := str_list_create(set)
	if list == unsafe { nil } { return error('cannot iterate Fontconfig string set') }
	return str_list(list)
}

fn owned_string(text &u8, what string) !string {
	if text == unsafe { nil } { return error(what) }
	defer { str_free(text) }
	return unsafe { text.vstring().clone() }
}

// list_fonts returns the installed fonts matching pattern. Each result holds
// only the named objects; an empty pattern matches every font.
pub fn list_fonts(pattern &Pattern, objects []string) !&FontSet {
	raw := pattern.raw()!
	for o in objects { valid_text(o)! }
	set := object_set_create()
	if set == unsafe { nil } { return error('cannot allocate object set') }
	defer { object_set_destroy(set) }
	for o in objects {
		if object_set_add(set, &char(o.str)) == 0 { return error('cannot add object: ${o}') }
	}
	fonts := font_list(unsafe { nil }, raw, set)
	if fonts == unsafe { nil } { return error('font listing failed') }
	return &FontSet{ handle: fonts }
}

// strings returns every string value of object in order; [] when unset.
pub fn (p &Pattern) strings(object string) ![]string {
	valid_text(object)!
	raw := p.raw()!
	mut result := []string{}
	for i := 0; i < 0x7fffffff; i++ {
		mut value := unsafe { &u8(nil) }
		status := pattern_get_string(raw, &char(object.str), i32(i), &value)
		if status == result_no_id || status == result_no_match { break }
		if status != result_match { return error('${object} value ${i} is not a string') }
		result << unsafe { value.vstring().clone() }
	}
	return result
}

// objects lists the property names set in the pattern.
pub fn (p &Pattern) objects() ![]string {
	raw := p.raw()!
	mut iter := FcPatternIter{}
	pattern_iter_start(raw, &iter)
	mut result := []string{}
	for pattern_iter_is_valid(raw, &iter) != 0 {
		name := pattern_iter_get_object(raw, &iter)
		if name != unsafe { nil } { result << unsafe { cstring_to_vstring(name) } }
		if pattern_iter_next(raw, &iter) == 0 { break }
	}
	return result
}

// format expands a Fontconfig format template such as '%{family}: %{style}'.
pub fn (p &Pattern) format(template string) !string {
	valid_text(template)!
	return owned_string(pattern_format(p.raw()!, template.str), 'invalid pattern format')
}

pub fn (p &Pattern) equal(other &Pattern) !bool {
	return pattern_equal(p.raw()!, other.raw()!) != 0
}

pub fn (p &Pattern) hash() !u32 { return pattern_hash(p.raw()!) }

// delete removes every value of object and reports whether any existed.
pub fn (p &Pattern) delete(object string) !bool {
	valid_text(object)!
	return pattern_del(p.raw()!, &char(object.str)) != 0
}

// identity_matrix is FcMatrixInit's identity transform.
pub fn identity_matrix() FcMatrix { return FcMatrix{ xx: 1, yy: 1 } }

// matrix copies the pattern's font transform.
pub fn (p &Pattern) matrix() !FcMatrix {
	mut m := &FcMatrix(unsafe { nil })
	if pattern_get_matrix(p.raw()!, c'matrix', 0, &m) != result_match || m == unsafe { nil } {
		return error('missing matrix property')
	}
	return *m
}

pub fn (p &Pattern) set_matrix(m FcMatrix) ! {
	for v in [m.xx, m.xy, m.yx, m.yy] {
		if math.is_nan(v) || math.is_inf(v, 0) { return error('font matrix must be finite') }
	}
	raw := p.raw()!
	pattern_del(raw, c'matrix')
	if pattern_add_matrix(raw, c'matrix', &m) == 0 { return error('cannot set font matrix') }
}

// charset returns an owned reference to the pattern's charset.
pub fn (p &Pattern) charset() !&Charset {
	mut chars := &FcCharSet(unsafe { nil })
	if pattern_get_char_set(p.raw()!, c'charset', 0, &chars) != result_match || chars == unsafe { nil } {
		return error('missing charset property')
	}
	owned := char_set_copy(chars)
	if owned == unsafe { nil } { return error('cannot copy charset') }
	return &Charset{ handle: owned }
}

fn (p &Pattern) lang_set() !&FcLangSet {
	mut langs := &FcLangSet(unsafe { nil })
	if pattern_get_lang_set(p.raw()!, c'lang', 0, &langs) != result_match || langs == unsafe { nil } {
		return error('missing lang property')
	}
	return langs
}

// languages lists the RFC 3066 languages a font pattern supports.
pub fn (p &Pattern) languages() ![]string { return str_set(lang_set_get_langs(p.lang_set()!)) }

// supports_language accepts a language with any territory: 'en' matches 'en-us'.
pub fn (p &Pattern) supports_language(lang string) !bool {
	valid_text(lang)!
	langs := p.lang_set() or { return false }
	return lang_set_has_lang(langs, lang.str) != lang_different_lang
}

// Charset arithmetic returns new owned sets.

fn wrap_charset(p &FcCharSet) !&Charset {
	if p == unsafe { nil } { return error('cannot allocate charset') }
	return &Charset{ handle: p }
}

pub fn (set &Charset) count() !int { return int(char_set_count(set.raw()!)) }

pub fn (set &Charset) equal(other &Charset) !bool {
	return char_set_equal(set.raw()!, other.raw()!) != 0
}

pub fn (set &Charset) is_subset_of(other &Charset) !bool {
	return char_set_is_subset(set.raw()!, other.raw()!) != 0
}

pub fn (set &Charset) union_with(other &Charset) !&Charset {
	return wrap_charset(char_set_union(set.raw()!, other.raw()!))
}

pub fn (set &Charset) intersection(other &Charset) !&Charset {
	return wrap_charset(char_set_intersect(set.raw()!, other.raw()!))
}

pub fn (set &Charset) difference(other &Charset) !&Charset {
	return wrap_charset(char_set_subtract(set.raw()!, other.raw()!))
}

// Process configuration. These act on the current Fontconfig configuration.

// add_font_file makes one font file available to this process only.
pub fn add_font_file(path string) ! {
	valid_text(path)!
	initialize()!
	if config_app_font_add_file(unsafe { nil }, path.str) == 0 {
		return error('cannot add font file: ${path}')
	}
}

// add_font_dir makes the fonts below a directory available to this process.
pub fn add_font_dir(path string) ! {
	valid_text(path)!
	initialize()!
	if config_app_font_add_dir(unsafe { nil }, path.str) == 0 {
		return error('cannot add font directory: ${path}')
	}
}

// clear_app_fonts forgets fonts added by add_font_file and add_font_dir.
// Patterns already returned stay valid.
pub fn clear_app_fonts() ! {
	initialize()!
	config_app_font_clear(unsafe { nil })
}

// font_dirs lists configured font directories and their subdirectories.
pub fn font_dirs() ![]string {
	initialize()!
	return str_list(config_get_font_dirs(unsafe { nil }))
}

pub fn config_files() ![]string {
	initialize()!
	return str_list(config_get_config_files(unsafe { nil }))
}

pub fn cache_dirs() ![]string {
	initialize()!
	return str_list(config_get_cache_dirs(unsafe { nil }))
}

// known_languages lists every language Fontconfig has orthography data for.
pub fn known_languages() ![]string { return str_set(get_langs()) }

// default_languages lists the languages from the environment, ending in 'en'.
pub fn default_languages() ![]string {
	initialize()!
	return str_set(get_default_langs())
}

// normalize_language turns a locale name into the closest language Fontconfig
// knows: 'en_US.UTF-8' becomes 'en'; an unknown 'xx_YY' becomes 'xx-yy'.
pub fn normalize_language(lang string) !string {
	if lang == '' { return error('empty language name') }
	valid_text(lang)!
	return owned_string(lang_normalize(lang.str), 'cannot normalize language: ${lang}')
}
