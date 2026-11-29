#ifndef VX11_RENDER_TEST_TRAP_H
#define VX11_RENDER_TEST_TRAP_H
#include <X11/Xlib.h>
/* Single-threaded test helper: records the first X error between begin and end. */
static int vx11_render_trapped;
static int vx11_render_trap(Display *d, XErrorEvent *e) {
    (void)d;
    if (!vx11_render_trapped) vx11_render_trapped = e->error_code;
    return 0;
}
static XErrorHandler vx11_render_previous;
static void vx11_render_trap_begin(Display *d) {
    XSync(d, False);
    vx11_render_trapped = 0;
    vx11_render_previous = XSetErrorHandler(vx11_render_trap);
}
static int vx11_render_trap_end(Display *d) {
    XSync(d, False);
    XSetErrorHandler(vx11_render_previous);
    return vx11_render_trapped;
}
#endif
