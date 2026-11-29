#ifndef VX11_FONTCONFIG_TYPES_H
#define VX11_FONTCONFIG_TYPES_H
#include <fontconfig/fontconfig.h>
/* Name FcValue's anonymous union so V can declare and copy it. */
typedef __typeof__(((FcValue *)0)->u) vx11_FcValueUnion;
#endif
