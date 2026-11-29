#ifndef VX11_RANDR_TEST_TRAP_H
#define VX11_RANDR_TEST_TRAP_H
#include <X11/Xlib.h>
/* Single-threaded test helper: records the first X error between begin and end. */
static int vx11_rr_trapped;
static int vx11_rr_trap(Display *d, XErrorEvent *e) {
    (void)d;
    if (!vx11_rr_trapped) vx11_rr_trapped = e->error_code;
    return 0;
}
static XErrorHandler vx11_rr_previous;
static void vx11_rr_trap_begin(Display *d) {
    XSync(d, False);
    vx11_rr_trapped = 0;
    vx11_rr_previous = XSetErrorHandler(vx11_rr_trap);
}
static int vx11_rr_trap_end(Display *d) {
    XSync(d, False);
    XSetErrorHandler(vx11_rr_previous);
    return vx11_rr_trapped;
}
#endif
