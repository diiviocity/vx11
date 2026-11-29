#ifndef VX11_COMPOSITE_TEST_ABI_H
#define VX11_COMPOSITE_TEST_ABI_H
#include <X11/extensions/Xcomposite.h>
/* Every numeric constant of composite/raw.c.v, in declaration order. */
static const long vx11_composite_test_numbers[] = {
    COMPOSITE_MAJOR, COMPOSITE_MINOR, CompositeRedirectAutomatic, CompositeRedirectManual,
    X_CompositeQueryVersion, X_CompositeRedirectWindow, X_CompositeRedirectSubwindows,
    X_CompositeUnredirectWindow, X_CompositeUnredirectSubwindows,
    X_CompositeCreateRegionFromBorderClip, X_CompositeNameWindowPixmap,
    X_CompositeGetOverlayWindow, X_CompositeReleaseOverlayWindow, CompositeNumberRequests,
    CompositeNumberEvents, XCOMPOSITE_MAJOR, XCOMPOSITE_MINOR, XCOMPOSITE_REVISION,
    XCOMPOSITE_VERSION,
};
static inline const long *vx11_composite_test_constants(int *count) {
    *count = (int)(sizeof(vx11_composite_test_numbers) / sizeof(vx11_composite_test_numbers[0]));
    return vx11_composite_test_numbers;
}
static inline const char *vx11_composite_test_name(void) { return COMPOSITE_NAME; }
#endif
