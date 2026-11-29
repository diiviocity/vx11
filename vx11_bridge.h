/* Generated from the installed X11 headers. */
#ifndef VX11_BRIDGE_H
#define VX11_BRIDGE_H
#include <X11/Xlib.h>
#include <X11/Xutil.h>
#include <X11/Xresource.h>
#include <X11/Xatom.h>
#include <X11/keysym.h>
#include <X11/cursorfont.h>
#include <X11/XKBlib.h>
typedef __typeof__(((XImage *)0)->f) XImage_f;
typedef __typeof__(((XClientMessageEvent *)0)->data) XClientMessageEvent_data;
typedef __typeof__(((XIMText *)0)->string) XIMText_string;
typedef __typeof__(((XIMStringConversionText *)0)->string) XIMStringConversionText_string;
typedef __typeof__(((XIMStatusDrawCallbackStruct *)0)->data) XIMStatusDrawCallbackStruct_data;
typedef __typeof__(((XSizeHints *)0)->min_aspect) XSizeHints_min_aspect;
static inline void * vx11_XSynchronize(Display * a0, int a1) {
 return (void *)XSynchronize(a0, a1);
}
static inline void * vx11_XSetAfterFunction(Display * a0, void * a1) {
 return (void *)XSetAfterFunction(a0, (int (*)(Display *))a1);
}
static inline void * vx11_XSetErrorHandler(void * a0) {
 return (void *)XSetErrorHandler((XErrorHandler)a0);
}
static inline void * vx11_XSetIOErrorHandler(void * a0) {
 return (void *)XSetIOErrorHandler((XIOErrorHandler)a0);
}
static inline void vx11_XSetIOErrorExitHandler(Display * a0, void * a1, void * a2) {
 XSetIOErrorExitHandler(a0, (XIOErrorExitHandler)a1, a2);
}
static inline int vx11_XCheckIfEvent(Display * a0, XEvent * a1, void * a2, XPointer a3) {
 return XCheckIfEvent(a0, a1, (int (*)(Display *, XEvent *, XPointer))a2, a3);
}
static inline int vx11_XIfEvent(Display * a0, XEvent * a1, void * a2, XPointer a3) {
 return XIfEvent(a0, a1, (int (*)(Display *, XEvent *, XPointer))a2, a3);
}
static inline int vx11_XPeekIfEvent(Display * a0, XEvent * a1, void * a2, XPointer a3) {
 return XPeekIfEvent(a0, a1, (int (*)(Display *, XEvent *, XPointer))a2, a3);
}
static inline char * vx11_XSetOMValues(XOM a0, void **args, int count) {
 switch(count) {
 case 0: return XSetOMValues(a0, (void *)0);
 case 2: return XSetOMValues(a0, args[0], args[1], (void *)0);
 case 4: return XSetOMValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XSetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline char * vx11_XGetOMValues(XOM a0, void **args, int count) {
 switch(count) {
 case 0: return XGetOMValues(a0, (void *)0);
 case 2: return XGetOMValues(a0, args[0], args[1], (void *)0);
 case 4: return XGetOMValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XGetOMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline XOC vx11_XCreateOC(XOM a0, void **args, int count) {
 switch(count) {
 case 0: return XCreateOC(a0, (void *)0);
 case 2: return XCreateOC(a0, args[0], args[1], (void *)0);
 case 4: return XCreateOC(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XCreateOC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline char * vx11_XSetOCValues(XOC a0, void **args, int count) {
 switch(count) {
 case 0: return XSetOCValues(a0, (void *)0);
 case 2: return XSetOCValues(a0, args[0], args[1], (void *)0);
 case 4: return XSetOCValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XSetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline char * vx11_XGetOCValues(XOC a0, void **args, int count) {
 switch(count) {
 case 0: return XGetOCValues(a0, (void *)0);
 case 2: return XGetOCValues(a0, args[0], args[1], (void *)0);
 case 4: return XGetOCValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XGetOCValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline char * vx11_XGetIMValues(XIM a0, void **args, int count) {
 switch(count) {
 case 0: return XGetIMValues(a0, (void *)0);
 case 2: return XGetIMValues(a0, args[0], args[1], (void *)0);
 case 4: return XGetIMValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XGetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline char * vx11_XSetIMValues(XIM a0, void **args, int count) {
 switch(count) {
 case 0: return XSetIMValues(a0, (void *)0);
 case 2: return XSetIMValues(a0, args[0], args[1], (void *)0);
 case 4: return XSetIMValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XSetIMValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline XIC vx11_XCreateIC(XIM a0, void **args, int count) {
 switch(count) {
 case 0: return XCreateIC(a0, (void *)0);
 case 2: return XCreateIC(a0, args[0], args[1], (void *)0);
 case 4: return XCreateIC(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XCreateIC(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline char * vx11_XSetICValues(XIC a0, void **args, int count) {
 switch(count) {
 case 0: return XSetICValues(a0, (void *)0);
 case 2: return XSetICValues(a0, args[0], args[1], (void *)0);
 case 4: return XSetICValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XSetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline char * vx11_XGetICValues(XIC a0, void **args, int count) {
 switch(count) {
 case 0: return XGetICValues(a0, (void *)0);
 case 2: return XGetICValues(a0, args[0], args[1], (void *)0);
 case 4: return XGetICValues(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XGetICValues(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline XVaNestedList vx11_XVaCreateNestedList(int a0, void **args, int count) {
 switch(count) {
 case 0: return XVaCreateNestedList(a0, (void *)0);
 case 2: return XVaCreateNestedList(a0, args[0], args[1], (void *)0);
 case 4: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], (void *)0);
 case 6: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], (void *)0);
 case 8: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], (void *)0);
 case 10: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], (void *)0);
 case 12: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], (void *)0);
 case 14: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], (void *)0);
 case 16: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], (void *)0);
 case 18: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], (void *)0);
 case 20: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], (void *)0);
 case 22: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], (void *)0);
 case 24: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], (void *)0);
 case 26: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], (void *)0);
 case 28: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], (void *)0);
 case 30: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], (void *)0);
 case 32: return XVaCreateNestedList(a0, args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7], args[8], args[9], args[10], args[11], args[12], args[13], args[14], args[15], args[16], args[17], args[18], args[19], args[20], args[21], args[22], args[23], args[24], args[25], args[26], args[27], args[28], args[29], args[30], args[31], (void *)0);
 default: return 0;
 }
}
static inline int vx11_XRegisterIMInstantiateCallback(Display * a0, struct _XrmHashBucketRec * a1, char * a2, char * a3, void * a4, XPointer a5) {
 return XRegisterIMInstantiateCallback(a0, a1, a2, a3, (XIDProc)a4, a5);
}
static inline int vx11_XUnregisterIMInstantiateCallback(Display * a0, struct _XrmHashBucketRec * a1, char * a2, char * a3, void * a4, XPointer a5) {
 return XUnregisterIMInstantiateCallback(a0, a1, a2, a3, (XIDProc)a4, a5);
}
static inline int vx11_XAddConnectionWatch(Display * a0, void * a1, XPointer a2) {
 return XAddConnectionWatch(a0, (XConnectionWatchProc)a1, a2);
}
static inline void vx11_XRemoveConnectionWatch(Display * a0, void * a1, XPointer a2) {
 XRemoveConnectionWatch(a0, (XConnectionWatchProc)a1, a2);
}
static inline int vx11_XrmEnumerateDatabase(XrmDatabase a0, XrmNameList a1, XrmClassList a2, int a3, void * a4, XPointer a5) {
 return XrmEnumerateDatabase(a0, a1, a2, a3, (int (*)(XrmDatabase *, XrmBindingList, XrmQuarkList, XrmRepresentation *, XrmValue *, XPointer))a4, a5);
}
static inline void vx11_XkbSetAtomFuncs(void * a0, void * a1) {
 XkbSetAtomFuncs((XkbInternAtomFunc)a0, (XkbGetAtomNameFunc)a1);
}
#endif
