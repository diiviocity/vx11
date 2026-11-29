#ifndef VX11_RANDR_TEST_ABI_H
#define VX11_RANDR_TEST_ABI_H
#include <limits.h>
#include <X11/extensions/Xrandr.h>
/* Fill fields with the maximum of their C type so V-side width mistakes truncate. */
static inline void vx11_rr_test_fill_mode(XRRModeInfo *m) {
    m->id = ULONG_MAX; m->dotClock = ULONG_MAX; m->modeFlags = ULONG_MAX;
    m->vTotal = UINT_MAX; m->nameLength = UINT_MAX;
}
static inline void vx11_rr_test_fill_output(XRROutputInfo *o) {
    o->timestamp = ULONG_MAX; o->mm_height = ULONG_MAX; o->connection = USHRT_MAX;
    o->subpixel_order = USHRT_MAX; o->npreferred = INT_MIN;
}
static inline void vx11_rr_test_fill_crtc_event(XRRCrtcChangeNotifyEvent *e) {
    e->crtc = ULONG_MAX; e->rotation = USHRT_MAX; e->x = INT_MIN; e->height = UINT_MAX;
}
static inline void vx11_rr_test_fill_screen_event(XRRScreenChangeNotifyEvent *e) {
    e->config_timestamp = ULONG_MAX; e->size_index = USHRT_MAX; e->rotation = USHRT_MAX;
    e->mheight = INT_MIN;
}
static inline void vx11_rr_test_fill_property(XRRPropertyInfo *p, long *values) {
    values[0] = LONG_MIN; p->values = values; p->num_values = 1; p->immutable = 1;
}
#endif
