// Generated from the installed fontconfig/fontconfig.h.
module fontconfig

fn C.FcBlanksCreate() &FcBlanks

// FcBlanksCreate: ownership and return codes follow the C library.
pub fn blanks_create() &FcBlanks {
	return C.FcBlanksCreate()
}

fn C.FcBlanksDestroy(arg0 &FcBlanks)

// FcBlanksDestroy: ownership and return codes follow the C library.
pub fn blanks_destroy(arg0 &FcBlanks) {
	C.FcBlanksDestroy(arg0)
}

fn C.FcBlanksAdd(arg0 &FcBlanks, arg1 u32) i32

// FcBlanksAdd: ownership and return codes follow the C library.
pub fn blanks_add(arg0 &FcBlanks, arg1 u32) i32 {
	return C.FcBlanksAdd(arg0, arg1)
}

fn C.FcBlanksIsMember(arg0 &FcBlanks, arg1 u32) i32

// FcBlanksIsMember: ownership and return codes follow the C library.
pub fn blanks_is_member(arg0 &FcBlanks, arg1 u32) i32 {
	return C.FcBlanksIsMember(arg0, arg1)
}

fn C.FcCacheDir(arg0 &FcCache) &u8

// FcCacheDir: ownership and return codes follow the C library.
pub fn cache_dir(arg0 &FcCache) &u8 {
	return C.FcCacheDir(arg0)
}

fn C.FcCacheCopySet(arg0 &FcCache) &FcFontSet

// FcCacheCopySet: ownership and return codes follow the C library.
pub fn cache_copy_set(arg0 &FcCache) &FcFontSet {
	return C.FcCacheCopySet(arg0)
}

fn C.FcCacheSubdir(arg0 &FcCache, arg1 i32) &u8

// FcCacheSubdir: ownership and return codes follow the C library.
pub fn cache_subdir(arg0 &FcCache, arg1 i32) &u8 {
	return C.FcCacheSubdir(arg0, arg1)
}

fn C.FcCacheNumSubdir(arg0 &FcCache) i32

// FcCacheNumSubdir: ownership and return codes follow the C library.
pub fn cache_num_subdir(arg0 &FcCache) i32 {
	return C.FcCacheNumSubdir(arg0)
}

fn C.FcCacheNumFont(arg0 &FcCache) i32

// FcCacheNumFont: ownership and return codes follow the C library.
pub fn cache_num_font(arg0 &FcCache) i32 {
	return C.FcCacheNumFont(arg0)
}

fn C.FcDirCacheUnlink(arg0 &u8, arg1 &FcConfig) i32

// FcDirCacheUnlink: ownership and return codes follow the C library.
pub fn dir_cache_unlink(arg0 &u8, arg1 &FcConfig) i32 {
	return C.FcDirCacheUnlink(arg0, arg1)
}

fn C.FcDirCacheValid(arg0 &u8) i32

// FcDirCacheValid: ownership and return codes follow the C library.
pub fn dir_cache_valid(arg0 &u8) i32 {
	return C.FcDirCacheValid(arg0)
}

fn C.FcDirCacheClean(arg0 &u8, arg1 i32) i32

// FcDirCacheClean: ownership and return codes follow the C library.
pub fn dir_cache_clean(arg0 &u8, arg1 i32) i32 {
	return C.FcDirCacheClean(arg0, arg1)
}

fn C.FcCacheCreateTagFile(arg0 &FcConfig)

// FcCacheCreateTagFile: ownership and return codes follow the C library.
pub fn cache_create_tag_file(arg0 &FcConfig) {
	C.FcCacheCreateTagFile(arg0)
}

fn C.FcDirCacheCreateUUID(arg0 &u8, arg1 i32, arg2 &FcConfig) i32

// FcDirCacheCreateUUID: ownership and return codes follow the C library.
pub fn dir_cache_create_uuid(arg0 &u8, arg1 i32, arg2 &FcConfig) i32 {
	return C.FcDirCacheCreateUUID(arg0, arg1, arg2)
}

fn C.FcDirCacheDeleteUUID(arg0 &u8, arg1 &FcConfig) i32

// FcDirCacheDeleteUUID: ownership and return codes follow the C library.
pub fn dir_cache_delete_uuid(arg0 &u8, arg1 &FcConfig) i32 {
	return C.FcDirCacheDeleteUUID(arg0, arg1)
}

fn C.FcConfigHome() &u8

// FcConfigHome: ownership and return codes follow the C library.
pub fn config_home() &u8 {
	return C.FcConfigHome()
}

fn C.FcConfigEnableHome(arg0 i32) i32

// FcConfigEnableHome: ownership and return codes follow the C library.
pub fn config_enable_home(arg0 i32) i32 {
	return C.FcConfigEnableHome(arg0)
}

fn C.FcConfigGetFilename(arg0 &FcConfig, arg1 &u8) &u8

// FcConfigGetFilename: ownership and return codes follow the C library.
pub fn config_get_filename(arg0 &FcConfig, arg1 &u8) &u8 {
	return C.FcConfigGetFilename(arg0, arg1)
}

fn C.FcConfigFilename(arg0 &u8) &u8

// FcConfigFilename: ownership and return codes follow the C library.
pub fn config_filename(arg0 &u8) &u8 {
	return C.FcConfigFilename(arg0)
}

fn C.FcConfigCreate() &FcConfig

// FcConfigCreate: ownership and return codes follow the C library.
pub fn config_create() &FcConfig {
	return C.FcConfigCreate()
}

fn C.FcConfigReference(arg0 &FcConfig) &FcConfig

// FcConfigReference: ownership and return codes follow the C library.
pub fn config_reference(arg0 &FcConfig) &FcConfig {
	return C.FcConfigReference(arg0)
}

fn C.FcConfigDestroy(arg0 &FcConfig)

// FcConfigDestroy: ownership and return codes follow the C library.
pub fn config_destroy(arg0 &FcConfig) {
	C.FcConfigDestroy(arg0)
}

fn C.FcConfigSetCurrent(arg0 &FcConfig) i32

// FcConfigSetCurrent: ownership and return codes follow the C library.
pub fn config_set_current(arg0 &FcConfig) i32 {
	return C.FcConfigSetCurrent(arg0)
}

fn C.FcConfigGetCurrent() &FcConfig

// FcConfigGetCurrent: ownership and return codes follow the C library.
pub fn config_get_current() &FcConfig {
	return C.FcConfigGetCurrent()
}

fn C.FcConfigUptoDate(arg0 &FcConfig) i32

// FcConfigUptoDate: ownership and return codes follow the C library.
pub fn config_upto_date(arg0 &FcConfig) i32 {
	return C.FcConfigUptoDate(arg0)
}

fn C.FcConfigBuildFonts(arg0 &FcConfig) i32

// FcConfigBuildFonts: ownership and return codes follow the C library.
pub fn config_build_fonts(arg0 &FcConfig) i32 {
	return C.FcConfigBuildFonts(arg0)
}

fn C.FcConfigGetFontDirs(arg0 &FcConfig) &FcStrList

// FcConfigGetFontDirs: ownership and return codes follow the C library.
pub fn config_get_font_dirs(arg0 &FcConfig) &FcStrList {
	return C.FcConfigGetFontDirs(arg0)
}

fn C.FcConfigGetConfigDirs(arg0 &FcConfig) &FcStrList

// FcConfigGetConfigDirs: ownership and return codes follow the C library.
pub fn config_get_config_dirs(arg0 &FcConfig) &FcStrList {
	return C.FcConfigGetConfigDirs(arg0)
}

fn C.FcConfigGetConfigFiles(arg0 &FcConfig) &FcStrList

// FcConfigGetConfigFiles: ownership and return codes follow the C library.
pub fn config_get_config_files(arg0 &FcConfig) &FcStrList {
	return C.FcConfigGetConfigFiles(arg0)
}

fn C.FcConfigGetCache(arg0 &FcConfig) &u8

// FcConfigGetCache: ownership and return codes follow the C library.
pub fn config_get_cache(arg0 &FcConfig) &u8 {
	return C.FcConfigGetCache(arg0)
}

fn C.FcConfigGetBlanks(arg0 &FcConfig) &FcBlanks

// FcConfigGetBlanks: ownership and return codes follow the C library.
pub fn config_get_blanks(arg0 &FcConfig) &FcBlanks {
	return C.FcConfigGetBlanks(arg0)
}

fn C.FcConfigGetCacheDirs(arg0 &FcConfig) &FcStrList

// FcConfigGetCacheDirs: ownership and return codes follow the C library.
pub fn config_get_cache_dirs(arg0 &FcConfig) &FcStrList {
	return C.FcConfigGetCacheDirs(arg0)
}

fn C.FcConfigGetRescanInterval(arg0 &FcConfig) i32

// FcConfigGetRescanInterval: ownership and return codes follow the C library.
pub fn config_get_rescan_interval(arg0 &FcConfig) i32 {
	return C.FcConfigGetRescanInterval(arg0)
}

fn C.FcConfigSetRescanInterval(arg0 &FcConfig, arg1 i32) i32

// FcConfigSetRescanInterval: ownership and return codes follow the C library.
pub fn config_set_rescan_interval(arg0 &FcConfig, arg1 i32) i32 {
	return C.FcConfigSetRescanInterval(arg0, arg1)
}

fn C.FcConfigGetFonts(arg0 &FcConfig, arg1 FcSetName) &FcFontSet

// FcConfigGetFonts: ownership and return codes follow the C library.
pub fn config_get_fonts(arg0 &FcConfig, arg1 FcSetName) &FcFontSet {
	return C.FcConfigGetFonts(arg0, arg1)
}

fn C.FcConfigAcceptFont(arg0 &FcConfig, arg1 &FcPattern) i32

// FcConfigAcceptFont: ownership and return codes follow the C library.
pub fn config_accept_font(arg0 &FcConfig, arg1 &FcPattern) i32 {
	return C.FcConfigAcceptFont(arg0, arg1)
}

fn C.FcConfigAcceptFilename(arg0 &FcConfig, arg1 &u8) i32

// FcConfigAcceptFilename: ownership and return codes follow the C library.
pub fn config_accept_filename(arg0 &FcConfig, arg1 &u8) i32 {
	return C.FcConfigAcceptFilename(arg0, arg1)
}

fn C.FcConfigAcceptFilter(arg0 &FcConfig, arg1 &FcPattern) i32

// FcConfigAcceptFilter: ownership and return codes follow the C library.
pub fn config_accept_filter(arg0 &FcConfig, arg1 &FcPattern) i32 {
	return C.FcConfigAcceptFilter(arg0, arg1)
}

fn C.FcConfigAppFontAddFile(arg0 &FcConfig, arg1 &u8) i32

// FcConfigAppFontAddFile: ownership and return codes follow the C library.
pub fn config_app_font_add_file(arg0 &FcConfig, arg1 &u8) i32 {
	return C.FcConfigAppFontAddFile(arg0, arg1)
}

fn C.FcConfigAppFontAddDir(arg0 &FcConfig, arg1 &u8) i32

// FcConfigAppFontAddDir: ownership and return codes follow the C library.
pub fn config_app_font_add_dir(arg0 &FcConfig, arg1 &u8) i32 {
	return C.FcConfigAppFontAddDir(arg0, arg1)
}

fn C.FcConfigAppFontClear(arg0 &FcConfig)

// FcConfigAppFontClear: ownership and return codes follow the C library.
pub fn config_app_font_clear(arg0 &FcConfig) {
	C.FcConfigAppFontClear(arg0)
}

fn C.FcConfigPreferAppFont(arg0 &FcConfig, arg1 i32)

// FcConfigPreferAppFont: ownership and return codes follow the C library.
pub fn config_prefer_app_font(arg0 &FcConfig, arg1 i32) {
	C.FcConfigPreferAppFont(arg0, arg1)
}

fn C.FcConfigSetWarningFlags(arg0 &FcConfig, arg1 i32, arg2 i32)

// FcConfigSetWarningFlags: ownership and return codes follow the C library.
pub fn config_set_warning_flags(arg0 &FcConfig, arg1 i32, arg2 i32) {
	C.FcConfigSetWarningFlags(arg0, arg1, arg2)
}

fn C.FcConfigGetWarningFlags(arg0 &FcConfig) i32

// FcConfigGetWarningFlags: ownership and return codes follow the C library.
pub fn config_get_warning_flags(arg0 &FcConfig) i32 {
	return C.FcConfigGetWarningFlags(arg0)
}

fn C.FcConfigSubstituteWithPat(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcPattern, arg3 FcMatchKind) i32

// FcConfigSubstituteWithPat: ownership and return codes follow the C library.
pub fn config_substitute_with_pat(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcPattern, arg3 FcMatchKind) i32 {
	return C.FcConfigSubstituteWithPat(arg0, arg1, arg2, arg3)
}

fn C.FcConfigSubstitute(arg0 &FcConfig, arg1 &FcPattern, arg2 FcMatchKind) i32

// FcConfigSubstitute: ownership and return codes follow the C library.
pub fn config_substitute(arg0 &FcConfig, arg1 &FcPattern, arg2 FcMatchKind) i32 {
	return C.FcConfigSubstitute(arg0, arg1, arg2)
}

fn C.FcConfigGetSysRoot(arg0 &FcConfig) &u8

// FcConfigGetSysRoot: ownership and return codes follow the C library.
pub fn config_get_sys_root(arg0 &FcConfig) &u8 {
	return C.FcConfigGetSysRoot(arg0)
}

fn C.FcConfigSetSysRoot(arg0 &FcConfig, arg1 &u8)

// FcConfigSetSysRoot: ownership and return codes follow the C library.
pub fn config_set_sys_root(arg0 &FcConfig, arg1 &u8) {
	C.FcConfigSetSysRoot(arg0, arg1)
}

fn C.vx11_FcConfigSetFontSetFilter(arg0 &FcConfig, arg1 voidptr, arg2 voidptr, arg3 voidptr) &FcConfig

// FcConfigSetFontSetFilter: ownership and return codes follow the C library.
pub fn config_set_font_set_filter(arg0 &FcConfig, arg1 FcFilterFontSetFunc, arg2 FcDestroyFunc, arg3 voidptr) &FcConfig {
	return C.vx11_FcConfigSetFontSetFilter(arg0, voidptr(arg1), voidptr(arg2), arg3)
}

fn C.FcConfigFileInfoIterInit(arg0 &FcConfig, arg1 &FcConfigFileInfoIter)

// FcConfigFileInfoIterInit: ownership and return codes follow the C library.
pub fn config_file_info_iter_init(arg0 &FcConfig, arg1 &FcConfigFileInfoIter) {
	C.FcConfigFileInfoIterInit(arg0, arg1)
}

fn C.FcConfigFileInfoIterNext(arg0 &FcConfig, arg1 &FcConfigFileInfoIter) i32

// FcConfigFileInfoIterNext: ownership and return codes follow the C library.
pub fn config_file_info_iter_next(arg0 &FcConfig, arg1 &FcConfigFileInfoIter) i32 {
	return C.FcConfigFileInfoIterNext(arg0, arg1)
}

fn C.FcConfigFileInfoIterGet(arg0 &FcConfig, arg1 &FcConfigFileInfoIter, arg2 &&u8, arg3 &&u8, arg4 &i32) i32

// FcConfigFileInfoIterGet: ownership and return codes follow the C library.
pub fn config_file_info_iter_get(arg0 &FcConfig, arg1 &FcConfigFileInfoIter, arg2 &&u8, arg3 &&u8, arg4 &i32) i32 {
	return C.FcConfigFileInfoIterGet(arg0, arg1, arg2, arg3, arg4)
}

fn C.FcCharSetCreate() &FcCharSet

// FcCharSetCreate: ownership and return codes follow the C library.
pub fn char_set_create() &FcCharSet {
	return C.FcCharSetCreate()
}

fn C.FcCharSetNew() &FcCharSet

// FcCharSetNew: ownership and return codes follow the C library.
pub fn char_set_new() &FcCharSet {
	return C.FcCharSetNew()
}

fn C.FcCharSetDestroy(arg0 &FcCharSet)

// FcCharSetDestroy: ownership and return codes follow the C library.
pub fn char_set_destroy(arg0 &FcCharSet) {
	C.FcCharSetDestroy(arg0)
}

fn C.FcCharSetAddChar(arg0 &FcCharSet, arg1 u32) i32

// FcCharSetAddChar: ownership and return codes follow the C library.
pub fn char_set_add_char(arg0 &FcCharSet, arg1 u32) i32 {
	return C.FcCharSetAddChar(arg0, arg1)
}

fn C.FcCharSetDelChar(arg0 &FcCharSet, arg1 u32) i32

// FcCharSetDelChar: ownership and return codes follow the C library.
pub fn char_set_del_char(arg0 &FcCharSet, arg1 u32) i32 {
	return C.FcCharSetDelChar(arg0, arg1)
}

fn C.FcCharSetCopy(arg0 &FcCharSet) &FcCharSet

// FcCharSetCopy: ownership and return codes follow the C library.
pub fn char_set_copy(arg0 &FcCharSet) &FcCharSet {
	return C.FcCharSetCopy(arg0)
}

fn C.FcCharSetEqual(arg0 &FcCharSet, arg1 &FcCharSet) i32

// FcCharSetEqual: ownership and return codes follow the C library.
pub fn char_set_equal(arg0 &FcCharSet, arg1 &FcCharSet) i32 {
	return C.FcCharSetEqual(arg0, arg1)
}

fn C.FcCharSetIntersect(arg0 &FcCharSet, arg1 &FcCharSet) &FcCharSet

// FcCharSetIntersect: ownership and return codes follow the C library.
pub fn char_set_intersect(arg0 &FcCharSet, arg1 &FcCharSet) &FcCharSet {
	return C.FcCharSetIntersect(arg0, arg1)
}

fn C.FcCharSetUnion(arg0 &FcCharSet, arg1 &FcCharSet) &FcCharSet

// FcCharSetUnion: ownership and return codes follow the C library.
pub fn char_set_union(arg0 &FcCharSet, arg1 &FcCharSet) &FcCharSet {
	return C.FcCharSetUnion(arg0, arg1)
}

fn C.FcCharSetSubtract(arg0 &FcCharSet, arg1 &FcCharSet) &FcCharSet

// FcCharSetSubtract: ownership and return codes follow the C library.
pub fn char_set_subtract(arg0 &FcCharSet, arg1 &FcCharSet) &FcCharSet {
	return C.FcCharSetSubtract(arg0, arg1)
}

fn C.FcCharSetMerge(arg0 &FcCharSet, arg1 &FcCharSet, arg2 &i32) i32

// FcCharSetMerge: ownership and return codes follow the C library.
pub fn char_set_merge(arg0 &FcCharSet, arg1 &FcCharSet, arg2 &i32) i32 {
	return C.FcCharSetMerge(arg0, arg1, arg2)
}

fn C.FcCharSetHasChar(arg0 &FcCharSet, arg1 u32) i32

// FcCharSetHasChar: ownership and return codes follow the C library.
pub fn char_set_has_char(arg0 &FcCharSet, arg1 u32) i32 {
	return C.FcCharSetHasChar(arg0, arg1)
}

fn C.FcCharSetCount(arg0 &FcCharSet) u32

// FcCharSetCount: ownership and return codes follow the C library.
pub fn char_set_count(arg0 &FcCharSet) u32 {
	return C.FcCharSetCount(arg0)
}

fn C.FcCharSetIntersectCount(arg0 &FcCharSet, arg1 &FcCharSet) u32

// FcCharSetIntersectCount: ownership and return codes follow the C library.
pub fn char_set_intersect_count(arg0 &FcCharSet, arg1 &FcCharSet) u32 {
	return C.FcCharSetIntersectCount(arg0, arg1)
}

fn C.FcCharSetSubtractCount(arg0 &FcCharSet, arg1 &FcCharSet) u32

// FcCharSetSubtractCount: ownership and return codes follow the C library.
pub fn char_set_subtract_count(arg0 &FcCharSet, arg1 &FcCharSet) u32 {
	return C.FcCharSetSubtractCount(arg0, arg1)
}

fn C.FcCharSetIsSubset(arg0 &FcCharSet, arg1 &FcCharSet) i32

// FcCharSetIsSubset: ownership and return codes follow the C library.
pub fn char_set_is_subset(arg0 &FcCharSet, arg1 &FcCharSet) i32 {
	return C.FcCharSetIsSubset(arg0, arg1)
}

fn C.FcCharSetFirstPage(arg0 &FcCharSet, arg1 &u32, arg2 &u32) u32

// FcCharSetFirstPage: ownership and return codes follow the C library.
pub fn char_set_first_page(arg0 &FcCharSet, arg1 &u32, arg2 &u32) u32 {
	return C.FcCharSetFirstPage(arg0, arg1, arg2)
}

fn C.FcCharSetNextPage(arg0 &FcCharSet, arg1 &u32, arg2 &u32) u32

// FcCharSetNextPage: ownership and return codes follow the C library.
pub fn char_set_next_page(arg0 &FcCharSet, arg1 &u32, arg2 &u32) u32 {
	return C.FcCharSetNextPage(arg0, arg1, arg2)
}

fn C.FcCharSetCoverage(arg0 &FcCharSet, arg1 u32, arg2 &u32) u32

// FcCharSetCoverage: ownership and return codes follow the C library.
pub fn char_set_coverage(arg0 &FcCharSet, arg1 u32, arg2 &u32) u32 {
	return C.FcCharSetCoverage(arg0, arg1, arg2)
}

fn C.FcValuePrint(arg0 FcValue)

// FcValuePrint: ownership and return codes follow the C library.
pub fn value_print(arg0 FcValue) {
	C.FcValuePrint(arg0)
}

fn C.FcPatternPrint(arg0 &FcPattern)

// FcPatternPrint: ownership and return codes follow the C library.
pub fn pattern_print(arg0 &FcPattern) {
	C.FcPatternPrint(arg0)
}

fn C.FcFontSetPrint(arg0 &FcFontSet)

// FcFontSetPrint: ownership and return codes follow the C library.
pub fn font_set_print(arg0 &FcFontSet) {
	C.FcFontSetPrint(arg0)
}

fn C.FcConfigGetDefaultLangs(arg0 &FcConfig) &FcStrSet

// FcConfigGetDefaultLangs: ownership and return codes follow the C library.
pub fn config_get_default_langs(arg0 &FcConfig) &FcStrSet {
	return C.FcConfigGetDefaultLangs(arg0)
}

fn C.FcGetDefaultLangs() &FcStrSet

// FcGetDefaultLangs: ownership and return codes follow the C library.
pub fn get_default_langs() &FcStrSet {
	return C.FcGetDefaultLangs()
}

fn C.FcConfigSetDefaultSubstitute(arg0 &FcConfig, arg1 &FcPattern)

// FcConfigSetDefaultSubstitute: ownership and return codes follow the C library.
pub fn config_set_default_substitute(arg0 &FcConfig, arg1 &FcPattern) {
	C.FcConfigSetDefaultSubstitute(arg0, arg1)
}

fn C.FcDefaultSubstitute(arg0 &FcPattern)

// FcDefaultSubstitute: ownership and return codes follow the C library.
pub fn default_substitute(arg0 &FcPattern) {
	C.FcDefaultSubstitute(arg0)
}

fn C.FcFileIsDir(arg0 &u8) i32

// FcFileIsDir: ownership and return codes follow the C library.
pub fn file_is_dir(arg0 &u8) i32 {
	return C.FcFileIsDir(arg0)
}

fn C.FcFileScan(arg0 &FcFontSet, arg1 &FcStrSet, arg2 &FcFileCache, arg3 &FcBlanks, arg4 &u8, arg5 i32) i32

// FcFileScan: ownership and return codes follow the C library.
pub fn file_scan(arg0 &FcFontSet, arg1 &FcStrSet, arg2 &FcFileCache, arg3 &FcBlanks, arg4 &u8, arg5 i32) i32 {
	return C.FcFileScan(arg0, arg1, arg2, arg3, arg4, arg5)
}

fn C.FcDirScan(arg0 &FcFontSet, arg1 &FcStrSet, arg2 &FcFileCache, arg3 &FcBlanks, arg4 &u8, arg5 i32) i32

// FcDirScan: ownership and return codes follow the C library.
pub fn dir_scan(arg0 &FcFontSet, arg1 &FcStrSet, arg2 &FcFileCache, arg3 &FcBlanks, arg4 &u8, arg5 i32) i32 {
	return C.FcDirScan(arg0, arg1, arg2, arg3, arg4, arg5)
}

fn C.FcDirSave(arg0 &FcFontSet, arg1 &FcStrSet, arg2 &u8) i32

// FcDirSave: ownership and return codes follow the C library.
pub fn dir_save(arg0 &FcFontSet, arg1 &FcStrSet, arg2 &u8) i32 {
	return C.FcDirSave(arg0, arg1, arg2)
}

fn C.FcDirCacheLoad(arg0 &u8, arg1 &FcConfig, arg2 &&u8) &FcCache

// FcDirCacheLoad: ownership and return codes follow the C library.
pub fn dir_cache_load(arg0 &u8, arg1 &FcConfig, arg2 &&u8) &FcCache {
	return C.FcDirCacheLoad(arg0, arg1, arg2)
}

fn C.FcDirCacheRescan(arg0 &u8, arg1 &FcConfig) &FcCache

// FcDirCacheRescan: ownership and return codes follow the C library.
pub fn dir_cache_rescan(arg0 &u8, arg1 &FcConfig) &FcCache {
	return C.FcDirCacheRescan(arg0, arg1)
}

fn C.FcDirCacheRead(arg0 &u8, arg1 i32, arg2 &FcConfig) &FcCache

// FcDirCacheRead: ownership and return codes follow the C library.
pub fn dir_cache_read(arg0 &u8, arg1 i32, arg2 &FcConfig) &FcCache {
	return C.FcDirCacheRead(arg0, arg1, arg2)
}

fn C.FcDirCacheLoadFile(arg0 &u8, arg1 voidptr) &FcCache

// FcDirCacheLoadFile: ownership and return codes follow the C library.
pub fn dir_cache_load_file(arg0 &u8, arg1 voidptr) &FcCache {
	return C.FcDirCacheLoadFile(arg0, arg1)
}

fn C.FcDirCacheUnload(arg0 &FcCache)

// FcDirCacheUnload: ownership and return codes follow the C library.
pub fn dir_cache_unload(arg0 &FcCache) {
	C.FcDirCacheUnload(arg0)
}

fn C.FcFontSetCreate() &FcFontSet

// FcFontSetCreate: ownership and return codes follow the C library.
pub fn font_set_create() &FcFontSet {
	return C.FcFontSetCreate()
}

fn C.FcFontSetDestroy(arg0 &FcFontSet)

// FcFontSetDestroy: ownership and return codes follow the C library.
pub fn font_set_destroy(arg0 &FcFontSet) {
	C.FcFontSetDestroy(arg0)
}

fn C.FcFontSetAdd(arg0 &FcFontSet, arg1 &FcPattern) i32

// FcFontSetAdd: ownership and return codes follow the C library.
pub fn font_set_add(arg0 &FcFontSet, arg1 &FcPattern) i32 {
	return C.FcFontSetAdd(arg0, arg1)
}

fn C.FcInitLoadConfig() &FcConfig

// FcInitLoadConfig: ownership and return codes follow the C library.
pub fn init_load_config() &FcConfig {
	return C.FcInitLoadConfig()
}

fn C.FcInitLoadConfigAndFonts() &FcConfig

// FcInitLoadConfigAndFonts: ownership and return codes follow the C library.
pub fn init_load_config_and_fonts() &FcConfig {
	return C.FcInitLoadConfigAndFonts()
}

fn C.FcInit() i32

// FcInit: ownership and return codes follow the C library.
pub fn fontconfig_init() i32 {
	return C.FcInit()
}

fn C.FcFini()

// FcFini: ownership and return codes follow the C library.
pub fn fini() {
	C.FcFini()
}

fn C.FcGetVersion() i32

// FcGetVersion: ownership and return codes follow the C library.
pub fn get_version() i32 {
	return C.FcGetVersion()
}

fn C.FcInitReinitialize() i32

// FcInitReinitialize: ownership and return codes follow the C library.
pub fn init_reinitialize() i32 {
	return C.FcInitReinitialize()
}

fn C.FcInitBringUptoDate() i32

// FcInitBringUptoDate: ownership and return codes follow the C library.
pub fn init_bring_upto_date() i32 {
	return C.FcInitBringUptoDate()
}

fn C.FcGetLangs() &FcStrSet

// FcGetLangs: ownership and return codes follow the C library.
pub fn get_langs() &FcStrSet {
	return C.FcGetLangs()
}

fn C.FcLangNormalize(arg0 &u8) &u8

// FcLangNormalize: ownership and return codes follow the C library.
pub fn lang_normalize(arg0 &u8) &u8 {
	return C.FcLangNormalize(arg0)
}

fn C.FcLangGetCharSet(arg0 &u8) &FcCharSet

// FcLangGetCharSet: ownership and return codes follow the C library.
pub fn lang_get_char_set(arg0 &u8) &FcCharSet {
	return C.FcLangGetCharSet(arg0)
}

fn C.FcLangSetCreate() &FcLangSet

// FcLangSetCreate: ownership and return codes follow the C library.
pub fn lang_set_create() &FcLangSet {
	return C.FcLangSetCreate()
}

fn C.FcLangSetDestroy(arg0 &FcLangSet)

// FcLangSetDestroy: ownership and return codes follow the C library.
pub fn lang_set_destroy(arg0 &FcLangSet) {
	C.FcLangSetDestroy(arg0)
}

fn C.FcLangSetCopy(arg0 &FcLangSet) &FcLangSet

// FcLangSetCopy: ownership and return codes follow the C library.
pub fn lang_set_copy(arg0 &FcLangSet) &FcLangSet {
	return C.FcLangSetCopy(arg0)
}

fn C.FcLangSetAdd(arg0 &FcLangSet, arg1 &u8) i32

// FcLangSetAdd: ownership and return codes follow the C library.
pub fn lang_set_add(arg0 &FcLangSet, arg1 &u8) i32 {
	return C.FcLangSetAdd(arg0, arg1)
}

fn C.FcLangSetDel(arg0 &FcLangSet, arg1 &u8) i32

// FcLangSetDel: ownership and return codes follow the C library.
pub fn lang_set_del(arg0 &FcLangSet, arg1 &u8) i32 {
	return C.FcLangSetDel(arg0, arg1)
}

fn C.FcLangSetHasLang(arg0 &FcLangSet, arg1 &u8) FcLangResult

// FcLangSetHasLang: ownership and return codes follow the C library.
pub fn lang_set_has_lang(arg0 &FcLangSet, arg1 &u8) FcLangResult {
	return C.FcLangSetHasLang(arg0, arg1)
}

fn C.FcLangSetCompare(arg0 &FcLangSet, arg1 &FcLangSet) FcLangResult

// FcLangSetCompare: ownership and return codes follow the C library.
pub fn lang_set_compare(arg0 &FcLangSet, arg1 &FcLangSet) FcLangResult {
	return C.FcLangSetCompare(arg0, arg1)
}

fn C.FcLangSetContains(arg0 &FcLangSet, arg1 &FcLangSet) i32

// FcLangSetContains: ownership and return codes follow the C library.
pub fn lang_set_contains(arg0 &FcLangSet, arg1 &FcLangSet) i32 {
	return C.FcLangSetContains(arg0, arg1)
}

fn C.FcLangSetEqual(arg0 &FcLangSet, arg1 &FcLangSet) i32

// FcLangSetEqual: ownership and return codes follow the C library.
pub fn lang_set_equal(arg0 &FcLangSet, arg1 &FcLangSet) i32 {
	return C.FcLangSetEqual(arg0, arg1)
}

fn C.FcLangSetHash(arg0 &FcLangSet) u32

// FcLangSetHash: ownership and return codes follow the C library.
pub fn lang_set_hash(arg0 &FcLangSet) u32 {
	return C.FcLangSetHash(arg0)
}

fn C.FcLangSetGetLangs(arg0 &FcLangSet) &FcStrSet

// FcLangSetGetLangs: ownership and return codes follow the C library.
pub fn lang_set_get_langs(arg0 &FcLangSet) &FcStrSet {
	return C.FcLangSetGetLangs(arg0)
}

fn C.FcLangSetUnion(arg0 &FcLangSet, arg1 &FcLangSet) &FcLangSet

// FcLangSetUnion: ownership and return codes follow the C library.
pub fn lang_set_union(arg0 &FcLangSet, arg1 &FcLangSet) &FcLangSet {
	return C.FcLangSetUnion(arg0, arg1)
}

fn C.FcLangSetSubtract(arg0 &FcLangSet, arg1 &FcLangSet) &FcLangSet

// FcLangSetSubtract: ownership and return codes follow the C library.
pub fn lang_set_subtract(arg0 &FcLangSet, arg1 &FcLangSet) &FcLangSet {
	return C.FcLangSetSubtract(arg0, arg1)
}

fn C.FcObjectSetCreate() &FcObjectSet

// FcObjectSetCreate: ownership and return codes follow the C library.
pub fn object_set_create() &FcObjectSet {
	return C.FcObjectSetCreate()
}

fn C.FcObjectSetAdd(arg0 &FcObjectSet, arg1 &char) i32

// FcObjectSetAdd: ownership and return codes follow the C library.
pub fn object_set_add(arg0 &FcObjectSet, arg1 &char) i32 {
	return C.FcObjectSetAdd(arg0, arg1)
}

fn C.FcObjectSetDestroy(arg0 &FcObjectSet)

// FcObjectSetDestroy: ownership and return codes follow the C library.
pub fn object_set_destroy(arg0 &FcObjectSet) {
	C.FcObjectSetDestroy(arg0)
}

fn C.FcFontSetList(arg0 &FcConfig, arg1 &&FcFontSet, arg2 i32, arg3 &FcPattern, arg4 &FcObjectSet) &FcFontSet

// FcFontSetList: ownership and return codes follow the C library.
pub fn font_set_list(arg0 &FcConfig, arg1 &&FcFontSet, arg2 i32, arg3 &FcPattern, arg4 &FcObjectSet) &FcFontSet {
	return C.FcFontSetList(arg0, arg1, arg2, arg3, arg4)
}

fn C.FcFontList(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcObjectSet) &FcFontSet

// FcFontList: ownership and return codes follow the C library.
pub fn font_list(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcObjectSet) &FcFontSet {
	return C.FcFontList(arg0, arg1, arg2)
}

fn C.FcAtomicCreate(arg0 &u8) &FcAtomic

// FcAtomicCreate: ownership and return codes follow the C library.
pub fn atomic_create(arg0 &u8) &FcAtomic {
	return C.FcAtomicCreate(arg0)
}

fn C.FcAtomicLock(arg0 &FcAtomic) i32

// FcAtomicLock: ownership and return codes follow the C library.
pub fn atomic_lock(arg0 &FcAtomic) i32 {
	return C.FcAtomicLock(arg0)
}

fn C.FcAtomicNewFile(arg0 &FcAtomic) &u8

// FcAtomicNewFile: ownership and return codes follow the C library.
pub fn atomic_new_file(arg0 &FcAtomic) &u8 {
	return C.FcAtomicNewFile(arg0)
}

fn C.FcAtomicOrigFile(arg0 &FcAtomic) &u8

// FcAtomicOrigFile: ownership and return codes follow the C library.
pub fn atomic_orig_file(arg0 &FcAtomic) &u8 {
	return C.FcAtomicOrigFile(arg0)
}

fn C.FcAtomicReplaceOrig(arg0 &FcAtomic) i32

// FcAtomicReplaceOrig: ownership and return codes follow the C library.
pub fn atomic_replace_orig(arg0 &FcAtomic) i32 {
	return C.FcAtomicReplaceOrig(arg0)
}

fn C.FcAtomicDeleteNew(arg0 &FcAtomic)

// FcAtomicDeleteNew: ownership and return codes follow the C library.
pub fn atomic_delete_new(arg0 &FcAtomic) {
	C.FcAtomicDeleteNew(arg0)
}

fn C.FcAtomicUnlock(arg0 &FcAtomic)

// FcAtomicUnlock: ownership and return codes follow the C library.
pub fn atomic_unlock(arg0 &FcAtomic) {
	C.FcAtomicUnlock(arg0)
}

fn C.FcAtomicDestroy(arg0 &FcAtomic)

// FcAtomicDestroy: ownership and return codes follow the C library.
pub fn atomic_destroy(arg0 &FcAtomic) {
	C.FcAtomicDestroy(arg0)
}

fn C.vx11_FcFontSetMatch(arg0 &FcConfig, arg1 &&FcFontSet, arg2 i32, arg3 &FcPattern, arg4 &FcResult) &FcPattern

// FcFontSetMatch: ownership and return codes follow the C library.
pub fn font_set_match(arg0 &FcConfig, arg1 &&FcFontSet, arg2 i32, arg3 &FcPattern, arg4 &FcResult) &FcPattern {
	return C.vx11_FcFontSetMatch(arg0, arg1, arg2, arg3, arg4)
}

fn C.vx11_FcFontMatch(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcResult) &FcPattern

// FcFontMatch: ownership and return codes follow the C library.
pub fn font_match(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcResult) &FcPattern {
	return C.vx11_FcFontMatch(arg0, arg1, arg2)
}

fn C.FcFontRenderPrepare(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcPattern) &FcPattern

// FcFontRenderPrepare: ownership and return codes follow the C library.
pub fn font_render_prepare(arg0 &FcConfig, arg1 &FcPattern, arg2 &FcPattern) &FcPattern {
	return C.FcFontRenderPrepare(arg0, arg1, arg2)
}

fn C.vx11_FcFontSetSort(arg0 &FcConfig, arg1 &&FcFontSet, arg2 i32, arg3 &FcPattern, arg4 i32, arg5 &&FcCharSet, arg6 &FcResult) &FcFontSet

// FcFontSetSort: ownership and return codes follow the C library.
pub fn font_set_sort(arg0 &FcConfig, arg1 &&FcFontSet, arg2 i32, arg3 &FcPattern, arg4 i32, arg5 &&FcCharSet, arg6 &FcResult) &FcFontSet {
	return C.vx11_FcFontSetSort(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
}

fn C.vx11_FcFontSort(arg0 &FcConfig, arg1 &FcPattern, arg2 i32, arg3 &&FcCharSet, arg4 &FcResult) &FcFontSet

// FcFontSort: ownership and return codes follow the C library.
pub fn font_sort(arg0 &FcConfig, arg1 &FcPattern, arg2 i32, arg3 &&FcCharSet, arg4 &FcResult) &FcFontSet {
	return C.vx11_FcFontSort(arg0, arg1, arg2, arg3, arg4)
}

fn C.FcFontSetSortDestroy(arg0 &FcFontSet)

// FcFontSetSortDestroy: ownership and return codes follow the C library.
pub fn font_set_sort_destroy(arg0 &FcFontSet) {
	C.FcFontSetSortDestroy(arg0)
}

fn C.FcMatrixCopy(arg0 &FcMatrix) &FcMatrix

// FcMatrixCopy: ownership and return codes follow the C library.
pub fn matrix_copy(arg0 &FcMatrix) &FcMatrix {
	return C.FcMatrixCopy(arg0)
}

fn C.FcMatrixEqual(arg0 &FcMatrix, arg1 &FcMatrix) i32

// FcMatrixEqual: ownership and return codes follow the C library.
pub fn matrix_equal(arg0 &FcMatrix, arg1 &FcMatrix) i32 {
	return C.FcMatrixEqual(arg0, arg1)
}

fn C.FcMatrixMultiply(arg0 &FcMatrix, arg1 &FcMatrix, arg2 &FcMatrix)

// FcMatrixMultiply: ownership and return codes follow the C library.
pub fn matrix_multiply(arg0 &FcMatrix, arg1 &FcMatrix, arg2 &FcMatrix) {
	C.FcMatrixMultiply(arg0, arg1, arg2)
}

fn C.FcMatrixRotate(arg0 &FcMatrix, arg1 f64, arg2 f64)

// FcMatrixRotate: ownership and return codes follow the C library.
pub fn matrix_rotate(arg0 &FcMatrix, arg1 f64, arg2 f64) {
	C.FcMatrixRotate(arg0, arg1, arg2)
}

fn C.FcMatrixScale(arg0 &FcMatrix, arg1 f64, arg2 f64)

// FcMatrixScale: ownership and return codes follow the C library.
pub fn matrix_scale(arg0 &FcMatrix, arg1 f64, arg2 f64) {
	C.FcMatrixScale(arg0, arg1, arg2)
}

fn C.FcMatrixShear(arg0 &FcMatrix, arg1 f64, arg2 f64)

// FcMatrixShear: ownership and return codes follow the C library.
pub fn matrix_shear(arg0 &FcMatrix, arg1 f64, arg2 f64) {
	C.FcMatrixShear(arg0, arg1, arg2)
}

fn C.FcNameRegisterObjectTypes(arg0 &FcObjectType, arg1 i32) i32

// FcNameRegisterObjectTypes: ownership and return codes follow the C library.
pub fn name_register_object_types(arg0 &FcObjectType, arg1 i32) i32 {
	return C.FcNameRegisterObjectTypes(arg0, arg1)
}

fn C.FcNameUnregisterObjectTypes(arg0 &FcObjectType, arg1 i32) i32

// FcNameUnregisterObjectTypes: ownership and return codes follow the C library.
pub fn name_unregister_object_types(arg0 &FcObjectType, arg1 i32) i32 {
	return C.FcNameUnregisterObjectTypes(arg0, arg1)
}

fn C.FcNameGetObjectType(arg0 &char) &FcObjectType

// FcNameGetObjectType: ownership and return codes follow the C library.
pub fn name_get_object_type(arg0 &char) &FcObjectType {
	return C.FcNameGetObjectType(arg0)
}

fn C.FcNameRegisterConstants(arg0 &FcConstant, arg1 i32) i32

// FcNameRegisterConstants: ownership and return codes follow the C library.
pub fn name_register_constants(arg0 &FcConstant, arg1 i32) i32 {
	return C.FcNameRegisterConstants(arg0, arg1)
}

fn C.FcNameUnregisterConstants(arg0 &FcConstant, arg1 i32) i32

// FcNameUnregisterConstants: ownership and return codes follow the C library.
pub fn name_unregister_constants(arg0 &FcConstant, arg1 i32) i32 {
	return C.FcNameUnregisterConstants(arg0, arg1)
}

fn C.FcNameGetConstant(arg0 &u8) &FcConstant

// FcNameGetConstant: ownership and return codes follow the C library.
pub fn name_get_constant(arg0 &u8) &FcConstant {
	return C.FcNameGetConstant(arg0)
}

fn C.FcNameGetConstantFor(arg0 &u8, arg1 &char) &FcConstant

// FcNameGetConstantFor: ownership and return codes follow the C library.
pub fn name_get_constant_for(arg0 &u8, arg1 &char) &FcConstant {
	return C.FcNameGetConstantFor(arg0, arg1)
}

fn C.FcNameConstant(arg0 &u8, arg1 &i32) i32

// FcNameConstant: ownership and return codes follow the C library.
pub fn name_constant(arg0 &u8, arg1 &i32) i32 {
	return C.FcNameConstant(arg0, arg1)
}

fn C.FcNameGetConstantNameFrom(arg0 &char, arg1 i32) &u8

// FcNameGetConstantNameFrom: ownership and return codes follow the C library.
pub fn name_get_constant_name_from(arg0 &char, arg1 i32) &u8 {
	return C.FcNameGetConstantNameFrom(arg0, arg1)
}

fn C.FcNameParse(arg0 &u8) &FcPattern

// FcNameParse: ownership and return codes follow the C library.
pub fn name_parse(arg0 &u8) &FcPattern {
	return C.FcNameParse(arg0)
}

fn C.FcNameUnparse(arg0 &FcPattern) &u8

// FcNameUnparse: ownership and return codes follow the C library.
pub fn name_unparse(arg0 &FcPattern) &u8 {
	return C.FcNameUnparse(arg0)
}

fn C.FcPatternCreate() &FcPattern

// FcPatternCreate: ownership and return codes follow the C library.
pub fn pattern_create() &FcPattern {
	return C.FcPatternCreate()
}

fn C.FcPatternDuplicate(arg0 &FcPattern) &FcPattern

// FcPatternDuplicate: ownership and return codes follow the C library.
pub fn pattern_duplicate(arg0 &FcPattern) &FcPattern {
	return C.FcPatternDuplicate(arg0)
}

fn C.FcPatternReference(arg0 &FcPattern)

// FcPatternReference: ownership and return codes follow the C library.
pub fn pattern_reference(arg0 &FcPattern) {
	C.FcPatternReference(arg0)
}

fn C.FcPatternFilter(arg0 &FcPattern, arg1 &FcObjectSet) &FcPattern

// FcPatternFilter: ownership and return codes follow the C library.
pub fn pattern_filter(arg0 &FcPattern, arg1 &FcObjectSet) &FcPattern {
	return C.FcPatternFilter(arg0, arg1)
}

fn C.FcValueDestroy(arg0 FcValue)

// FcValueDestroy: ownership and return codes follow the C library.
pub fn value_destroy(arg0 FcValue) {
	C.FcValueDestroy(arg0)
}

fn C.FcValueEqual(arg0 FcValue, arg1 FcValue) i32

// FcValueEqual: ownership and return codes follow the C library.
pub fn value_equal(arg0 FcValue, arg1 FcValue) i32 {
	return C.FcValueEqual(arg0, arg1)
}

fn C.FcValueSave(arg0 FcValue) FcValue

// FcValueSave: ownership and return codes follow the C library.
pub fn value_save(arg0 FcValue) FcValue {
	return C.FcValueSave(arg0)
}

fn C.FcPatternDestroy(arg0 &FcPattern)

// FcPatternDestroy: ownership and return codes follow the C library.
pub fn pattern_destroy(arg0 &FcPattern) {
	C.FcPatternDestroy(arg0)
}

fn C.FcPatternObjectCount(arg0 &FcPattern) i32

// FcPatternObjectCount: ownership and return codes follow the C library.
pub fn pattern_object_count(arg0 &FcPattern) i32 {
	return C.FcPatternObjectCount(arg0)
}

fn C.FcPatternEqual(arg0 &FcPattern, arg1 &FcPattern) i32

// FcPatternEqual: ownership and return codes follow the C library.
pub fn pattern_equal(arg0 &FcPattern, arg1 &FcPattern) i32 {
	return C.FcPatternEqual(arg0, arg1)
}

fn C.FcPatternEqualSubset(arg0 &FcPattern, arg1 &FcPattern, arg2 &FcObjectSet) i32

// FcPatternEqualSubset: ownership and return codes follow the C library.
pub fn pattern_equal_subset(arg0 &FcPattern, arg1 &FcPattern, arg2 &FcObjectSet) i32 {
	return C.FcPatternEqualSubset(arg0, arg1, arg2)
}

fn C.FcPatternHash(arg0 &FcPattern) u32

// FcPatternHash: ownership and return codes follow the C library.
pub fn pattern_hash(arg0 &FcPattern) u32 {
	return C.FcPatternHash(arg0)
}

fn C.FcPatternAdd(arg0 &FcPattern, arg1 &char, arg2 FcValue, arg3 i32) i32

// FcPatternAdd: ownership and return codes follow the C library.
pub fn pattern_add(arg0 &FcPattern, arg1 &char, arg2 FcValue, arg3 i32) i32 {
	return C.FcPatternAdd(arg0, arg1, arg2, arg3)
}

fn C.FcPatternAddWeak(arg0 &FcPattern, arg1 &char, arg2 FcValue, arg3 i32) i32

// FcPatternAddWeak: ownership and return codes follow the C library.
pub fn pattern_add_weak(arg0 &FcPattern, arg1 &char, arg2 FcValue, arg3 i32) i32 {
	return C.FcPatternAddWeak(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGet(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &FcValue) FcResult

// FcPatternGet: ownership and return codes follow the C library.
pub fn pattern_get(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &FcValue) FcResult {
	return C.FcPatternGet(arg0, arg1, arg2, arg3)
}

fn C.vx11_FcPatternGetWithBinding(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &FcValue, arg4 &FcValueBinding) FcResult

// FcPatternGetWithBinding: ownership and return codes follow the C library.
pub fn pattern_get_with_binding(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &FcValue, arg4 &FcValueBinding) FcResult {
	return C.vx11_FcPatternGetWithBinding(arg0, arg1, arg2, arg3, arg4)
}

fn C.FcPatternDel(arg0 &FcPattern, arg1 &char) i32

// FcPatternDel: ownership and return codes follow the C library.
pub fn pattern_del(arg0 &FcPattern, arg1 &char) i32 {
	return C.FcPatternDel(arg0, arg1)
}

fn C.FcPatternRemove(arg0 &FcPattern, arg1 &char, arg2 i32) i32

// FcPatternRemove: ownership and return codes follow the C library.
pub fn pattern_remove(arg0 &FcPattern, arg1 &char, arg2 i32) i32 {
	return C.FcPatternRemove(arg0, arg1, arg2)
}

fn C.FcPatternAddInteger(arg0 &FcPattern, arg1 &char, arg2 i32) i32

// FcPatternAddInteger: ownership and return codes follow the C library.
pub fn pattern_add_integer(arg0 &FcPattern, arg1 &char, arg2 i32) i32 {
	return C.FcPatternAddInteger(arg0, arg1, arg2)
}

fn C.FcPatternAddDouble(arg0 &FcPattern, arg1 &char, arg2 f64) i32

// FcPatternAddDouble: ownership and return codes follow the C library.
pub fn pattern_add_double(arg0 &FcPattern, arg1 &char, arg2 f64) i32 {
	return C.FcPatternAddDouble(arg0, arg1, arg2)
}

fn C.FcPatternAddString(arg0 &FcPattern, arg1 &char, arg2 &u8) i32

// FcPatternAddString: ownership and return codes follow the C library.
pub fn pattern_add_string(arg0 &FcPattern, arg1 &char, arg2 &u8) i32 {
	return C.FcPatternAddString(arg0, arg1, arg2)
}

fn C.FcPatternAddMatrix(arg0 &FcPattern, arg1 &char, arg2 &FcMatrix) i32

// FcPatternAddMatrix: ownership and return codes follow the C library.
pub fn pattern_add_matrix(arg0 &FcPattern, arg1 &char, arg2 &FcMatrix) i32 {
	return C.FcPatternAddMatrix(arg0, arg1, arg2)
}

fn C.FcPatternAddCharSet(arg0 &FcPattern, arg1 &char, arg2 &FcCharSet) i32

// FcPatternAddCharSet: ownership and return codes follow the C library.
pub fn pattern_add_char_set(arg0 &FcPattern, arg1 &char, arg2 &FcCharSet) i32 {
	return C.FcPatternAddCharSet(arg0, arg1, arg2)
}

fn C.FcPatternAddBool(arg0 &FcPattern, arg1 &char, arg2 i32) i32

// FcPatternAddBool: ownership and return codes follow the C library.
pub fn pattern_add_bool(arg0 &FcPattern, arg1 &char, arg2 i32) i32 {
	return C.FcPatternAddBool(arg0, arg1, arg2)
}

fn C.FcPatternAddLangSet(arg0 &FcPattern, arg1 &char, arg2 &FcLangSet) i32

// FcPatternAddLangSet: ownership and return codes follow the C library.
pub fn pattern_add_lang_set(arg0 &FcPattern, arg1 &char, arg2 &FcLangSet) i32 {
	return C.FcPatternAddLangSet(arg0, arg1, arg2)
}

fn C.FcPatternAddRange(arg0 &FcPattern, arg1 &char, arg2 &FcRange) i32

// FcPatternAddRange: ownership and return codes follow the C library.
pub fn pattern_add_range(arg0 &FcPattern, arg1 &char, arg2 &FcRange) i32 {
	return C.FcPatternAddRange(arg0, arg1, arg2)
}

fn C.FcPatternGetInteger(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &i32) FcResult

// FcPatternGetInteger: ownership and return codes follow the C library.
pub fn pattern_get_integer(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &i32) FcResult {
	return C.FcPatternGetInteger(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGetDouble(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &f64) FcResult

// FcPatternGetDouble: ownership and return codes follow the C library.
pub fn pattern_get_double(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &f64) FcResult {
	return C.FcPatternGetDouble(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGetString(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&u8) FcResult

// FcPatternGetString: ownership and return codes follow the C library.
pub fn pattern_get_string(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&u8) FcResult {
	return C.FcPatternGetString(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGetMatrix(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcMatrix) FcResult

// FcPatternGetMatrix: ownership and return codes follow the C library.
pub fn pattern_get_matrix(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcMatrix) FcResult {
	return C.FcPatternGetMatrix(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGetCharSet(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcCharSet) FcResult

// FcPatternGetCharSet: ownership and return codes follow the C library.
pub fn pattern_get_char_set(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcCharSet) FcResult {
	return C.FcPatternGetCharSet(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGetBool(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &i32) FcResult

// FcPatternGetBool: ownership and return codes follow the C library.
pub fn pattern_get_bool(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &i32) FcResult {
	return C.FcPatternGetBool(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGetLangSet(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcLangSet) FcResult

// FcPatternGetLangSet: ownership and return codes follow the C library.
pub fn pattern_get_lang_set(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcLangSet) FcResult {
	return C.FcPatternGetLangSet(arg0, arg1, arg2, arg3)
}

fn C.FcPatternGetRange(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcRange) FcResult

// FcPatternGetRange: ownership and return codes follow the C library.
pub fn pattern_get_range(arg0 &FcPattern, arg1 &char, arg2 i32, arg3 &&FcRange) FcResult {
	return C.FcPatternGetRange(arg0, arg1, arg2, arg3)
}

fn C.FcPatternFormat(arg0 &FcPattern, arg1 &u8) &u8

// FcPatternFormat: ownership and return codes follow the C library.
pub fn pattern_format(arg0 &FcPattern, arg1 &u8) &u8 {
	return C.FcPatternFormat(arg0, arg1)
}

fn C.FcRangeCreateDouble(arg0 f64, arg1 f64) &FcRange

// FcRangeCreateDouble: ownership and return codes follow the C library.
pub fn range_create_double(arg0 f64, arg1 f64) &FcRange {
	return C.FcRangeCreateDouble(arg0, arg1)
}

fn C.FcRangeCreateInteger(arg0 u32, arg1 u32) &FcRange

// FcRangeCreateInteger: ownership and return codes follow the C library.
pub fn range_create_integer(arg0 u32, arg1 u32) &FcRange {
	return C.FcRangeCreateInteger(arg0, arg1)
}

fn C.FcRangeDestroy(arg0 &FcRange)

// FcRangeDestroy: ownership and return codes follow the C library.
pub fn range_destroy(arg0 &FcRange) {
	C.FcRangeDestroy(arg0)
}

fn C.FcRangeCopy(arg0 &FcRange) &FcRange

// FcRangeCopy: ownership and return codes follow the C library.
pub fn range_copy(arg0 &FcRange) &FcRange {
	return C.FcRangeCopy(arg0)
}

fn C.FcRangeGetDouble(arg0 &FcRange, arg1 &f64, arg2 &f64) i32

// FcRangeGetDouble: ownership and return codes follow the C library.
pub fn range_get_double(arg0 &FcRange, arg1 &f64, arg2 &f64) i32 {
	return C.FcRangeGetDouble(arg0, arg1, arg2)
}

fn C.FcPatternIterStart(arg0 &FcPattern, arg1 &FcPatternIter)

// FcPatternIterStart: ownership and return codes follow the C library.
pub fn pattern_iter_start(arg0 &FcPattern, arg1 &FcPatternIter) {
	C.FcPatternIterStart(arg0, arg1)
}

fn C.FcPatternIterNext(arg0 &FcPattern, arg1 &FcPatternIter) i32

// FcPatternIterNext: ownership and return codes follow the C library.
pub fn pattern_iter_next(arg0 &FcPattern, arg1 &FcPatternIter) i32 {
	return C.FcPatternIterNext(arg0, arg1)
}

fn C.FcPatternIterEqual(arg0 &FcPattern, arg1 &FcPatternIter, arg2 &FcPattern, arg3 &FcPatternIter) i32

// FcPatternIterEqual: ownership and return codes follow the C library.
pub fn pattern_iter_equal(arg0 &FcPattern, arg1 &FcPatternIter, arg2 &FcPattern, arg3 &FcPatternIter) i32 {
	return C.FcPatternIterEqual(arg0, arg1, arg2, arg3)
}

fn C.FcPatternFindIter(arg0 &FcPattern, arg1 &FcPatternIter, arg2 &char) i32

// FcPatternFindIter: ownership and return codes follow the C library.
pub fn pattern_find_iter(arg0 &FcPattern, arg1 &FcPatternIter, arg2 &char) i32 {
	return C.FcPatternFindIter(arg0, arg1, arg2)
}

fn C.FcPatternIterIsValid(arg0 &FcPattern, arg1 &FcPatternIter) i32

// FcPatternIterIsValid: ownership and return codes follow the C library.
pub fn pattern_iter_is_valid(arg0 &FcPattern, arg1 &FcPatternIter) i32 {
	return C.FcPatternIterIsValid(arg0, arg1)
}

fn C.FcPatternIterGetObject(arg0 &FcPattern, arg1 &FcPatternIter) &char

// FcPatternIterGetObject: ownership and return codes follow the C library.
pub fn pattern_iter_get_object(arg0 &FcPattern, arg1 &FcPatternIter) &char {
	return C.FcPatternIterGetObject(arg0, arg1)
}

fn C.FcPatternIterValueCount(arg0 &FcPattern, arg1 &FcPatternIter) i32

// FcPatternIterValueCount: ownership and return codes follow the C library.
pub fn pattern_iter_value_count(arg0 &FcPattern, arg1 &FcPatternIter) i32 {
	return C.FcPatternIterValueCount(arg0, arg1)
}

fn C.vx11_FcPatternIterGetValue(arg0 &FcPattern, arg1 &FcPatternIter, arg2 i32, arg3 &FcValue, arg4 &FcValueBinding) FcResult

// FcPatternIterGetValue: ownership and return codes follow the C library.
pub fn pattern_iter_get_value(arg0 &FcPattern, arg1 &FcPatternIter, arg2 i32, arg3 &FcValue, arg4 &FcValueBinding) FcResult {
	return C.vx11_FcPatternIterGetValue(arg0, arg1, arg2, arg3, arg4)
}

fn C.FcWeightFromOpenType(arg0 i32) i32

// FcWeightFromOpenType: ownership and return codes follow the C library.
pub fn weight_from_open_type(arg0 i32) i32 {
	return C.FcWeightFromOpenType(arg0)
}

fn C.FcWeightFromOpenTypeDouble(arg0 f64) f64

// FcWeightFromOpenTypeDouble: ownership and return codes follow the C library.
pub fn weight_from_open_type_double(arg0 f64) f64 {
	return C.FcWeightFromOpenTypeDouble(arg0)
}

fn C.FcWeightToOpenType(arg0 i32) i32

// FcWeightToOpenType: ownership and return codes follow the C library.
pub fn weight_to_open_type(arg0 i32) i32 {
	return C.FcWeightToOpenType(arg0)
}

fn C.FcWeightToOpenTypeDouble(arg0 f64) f64

// FcWeightToOpenTypeDouble: ownership and return codes follow the C library.
pub fn weight_to_open_type_double(arg0 f64) f64 {
	return C.FcWeightToOpenTypeDouble(arg0)
}

fn C.FcStrCopy(arg0 &u8) &u8

// FcStrCopy: ownership and return codes follow the C library.
pub fn str_copy(arg0 &u8) &u8 {
	return C.FcStrCopy(arg0)
}

fn C.FcStrCopyFilename(arg0 &u8) &u8

// FcStrCopyFilename: ownership and return codes follow the C library.
pub fn str_copy_filename(arg0 &u8) &u8 {
	return C.FcStrCopyFilename(arg0)
}

fn C.FcStrPlus(arg0 &u8, arg1 &u8) &u8

// FcStrPlus: ownership and return codes follow the C library.
pub fn str_plus(arg0 &u8, arg1 &u8) &u8 {
	return C.FcStrPlus(arg0, arg1)
}

fn C.FcStrFree(arg0 &u8)

// FcStrFree: ownership and return codes follow the C library.
pub fn str_free(arg0 &u8) {
	C.FcStrFree(arg0)
}

fn C.FcStrDowncase(arg0 &u8) &u8

// FcStrDowncase: ownership and return codes follow the C library.
pub fn str_downcase(arg0 &u8) &u8 {
	return C.FcStrDowncase(arg0)
}

fn C.FcStrCmpIgnoreCase(arg0 &u8, arg1 &u8) i32

// FcStrCmpIgnoreCase: ownership and return codes follow the C library.
pub fn str_cmp_ignore_case(arg0 &u8, arg1 &u8) i32 {
	return C.FcStrCmpIgnoreCase(arg0, arg1)
}

fn C.FcStrCmp(arg0 &u8, arg1 &u8) i32

// FcStrCmp: ownership and return codes follow the C library.
pub fn str_cmp(arg0 &u8, arg1 &u8) i32 {
	return C.FcStrCmp(arg0, arg1)
}

fn C.FcStrStrIgnoreCase(arg0 &u8, arg1 &u8) &u8

// FcStrStrIgnoreCase: ownership and return codes follow the C library.
pub fn str_str_ignore_case(arg0 &u8, arg1 &u8) &u8 {
	return C.FcStrStrIgnoreCase(arg0, arg1)
}

fn C.FcStrStr(arg0 &u8, arg1 &u8) &u8

// FcStrStr: ownership and return codes follow the C library.
pub fn str_str(arg0 &u8, arg1 &u8) &u8 {
	return C.FcStrStr(arg0, arg1)
}

fn C.FcUtf8ToUcs4(arg0 &u8, arg1 &u32, arg2 i32) i32

// FcUtf8ToUcs4: ownership and return codes follow the C library.
pub fn utf8_to_ucs4(arg0 &u8, arg1 &u32, arg2 i32) i32 {
	return C.FcUtf8ToUcs4(arg0, arg1, arg2)
}

fn C.FcUtf8Len(arg0 &u8, arg1 i32, arg2 &i32, arg3 &i32) i32

// FcUtf8Len: ownership and return codes follow the C library.
pub fn utf8_len(arg0 &u8, arg1 i32, arg2 &i32, arg3 &i32) i32 {
	return C.FcUtf8Len(arg0, arg1, arg2, arg3)
}

fn C.FcUcs4ToUtf8(arg0 u32, arg1 &u8) i32

// FcUcs4ToUtf8: ownership and return codes follow the C library.
pub fn ucs4_to_utf8(arg0 u32, arg1 &u8) i32 {
	return C.FcUcs4ToUtf8(arg0, arg1)
}

fn C.FcUtf16ToUcs4(arg0 &u8, arg1 FcEndian, arg2 &u32, arg3 i32) i32

// FcUtf16ToUcs4: ownership and return codes follow the C library.
pub fn utf16_to_ucs4(arg0 &u8, arg1 FcEndian, arg2 &u32, arg3 i32) i32 {
	return C.FcUtf16ToUcs4(arg0, arg1, arg2, arg3)
}

fn C.FcUtf16Len(arg0 &u8, arg1 FcEndian, arg2 i32, arg3 &i32, arg4 &i32) i32

// FcUtf16Len: ownership and return codes follow the C library.
pub fn utf16_len(arg0 &u8, arg1 FcEndian, arg2 i32, arg3 &i32, arg4 &i32) i32 {
	return C.FcUtf16Len(arg0, arg1, arg2, arg3, arg4)
}

fn C.FcStrDirname(arg0 &u8) &u8

// FcStrDirname: ownership and return codes follow the C library.
pub fn str_dirname(arg0 &u8) &u8 {
	return C.FcStrDirname(arg0)
}

fn C.FcStrBasename(arg0 &u8) &u8

// FcStrBasename: ownership and return codes follow the C library.
pub fn str_basename(arg0 &u8) &u8 {
	return C.FcStrBasename(arg0)
}

fn C.FcStrSetCreate() &FcStrSet

// FcStrSetCreate: ownership and return codes follow the C library.
pub fn str_set_create() &FcStrSet {
	return C.FcStrSetCreate()
}

fn C.FcStrSetMember(arg0 &FcStrSet, arg1 &u8) i32

// FcStrSetMember: ownership and return codes follow the C library.
pub fn str_set_member(arg0 &FcStrSet, arg1 &u8) i32 {
	return C.FcStrSetMember(arg0, arg1)
}

fn C.FcStrSetEqual(arg0 &FcStrSet, arg1 &FcStrSet) i32

// FcStrSetEqual: ownership and return codes follow the C library.
pub fn str_set_equal(arg0 &FcStrSet, arg1 &FcStrSet) i32 {
	return C.FcStrSetEqual(arg0, arg1)
}

fn C.FcStrSetAdd(arg0 &FcStrSet, arg1 &u8) i32

// FcStrSetAdd: ownership and return codes follow the C library.
pub fn str_set_add(arg0 &FcStrSet, arg1 &u8) i32 {
	return C.FcStrSetAdd(arg0, arg1)
}

fn C.FcStrSetAddFilename(arg0 &FcStrSet, arg1 &u8) i32

// FcStrSetAddFilename: ownership and return codes follow the C library.
pub fn str_set_add_filename(arg0 &FcStrSet, arg1 &u8) i32 {
	return C.FcStrSetAddFilename(arg0, arg1)
}

fn C.FcStrSetDel(arg0 &FcStrSet, arg1 &u8) i32

// FcStrSetDel: ownership and return codes follow the C library.
pub fn str_set_del(arg0 &FcStrSet, arg1 &u8) i32 {
	return C.FcStrSetDel(arg0, arg1)
}

fn C.FcStrSetDestroy(arg0 &FcStrSet)

// FcStrSetDestroy: ownership and return codes follow the C library.
pub fn str_set_destroy(arg0 &FcStrSet) {
	C.FcStrSetDestroy(arg0)
}

fn C.FcStrListCreate(arg0 &FcStrSet) &FcStrList

// FcStrListCreate: ownership and return codes follow the C library.
pub fn str_list_create(arg0 &FcStrSet) &FcStrList {
	return C.FcStrListCreate(arg0)
}

fn C.FcStrListFirst(arg0 &FcStrList)

// FcStrListFirst: ownership and return codes follow the C library.
pub fn str_list_first(arg0 &FcStrList) {
	C.FcStrListFirst(arg0)
}

fn C.FcStrListNext(arg0 &FcStrList) &u8

// FcStrListNext: ownership and return codes follow the C library.
pub fn str_list_next(arg0 &FcStrList) &u8 {
	return C.FcStrListNext(arg0)
}

fn C.FcStrListDone(arg0 &FcStrList)

// FcStrListDone: ownership and return codes follow the C library.
pub fn str_list_done(arg0 &FcStrList) {
	C.FcStrListDone(arg0)
}

fn C.FcConfigParseAndLoad(arg0 &FcConfig, arg1 &u8, arg2 i32) i32

// FcConfigParseAndLoad: ownership and return codes follow the C library.
pub fn config_parse_and_load(arg0 &FcConfig, arg1 &u8, arg2 i32) i32 {
	return C.FcConfigParseAndLoad(arg0, arg1, arg2)
}

fn C.FcConfigParseAndLoadFromMemory(arg0 &FcConfig, arg1 &u8, arg2 i32) i32

// FcConfigParseAndLoadFromMemory: ownership and return codes follow the C library.
pub fn config_parse_and_load_from_memory(arg0 &FcConfig, arg1 &u8, arg2 i32) i32 {
	return C.FcConfigParseAndLoadFromMemory(arg0, arg1, arg2)
}

fn C.FcConfigFileGenerate(arg0 &FcConfig, arg1 &FcPattern, arg2 &u8) &u8

// FcConfigFileGenerate: ownership and return codes follow the C library.
pub fn config_file_generate(arg0 &FcConfig, arg1 &FcPattern, arg2 &u8) &u8 {
	return C.FcConfigFileGenerate(arg0, arg1, arg2)
}
