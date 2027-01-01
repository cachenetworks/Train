#include <stddef.h>
#include <stdint.h>
#include <png.h>
_Static_assert(sizeof(void*)==8 && sizeof(size_t)==8,"LP64");
_Static_assert(sizeof(png_image)==104,"png_image size");
#define OFF(field,n) _Static_assert(offsetof(png_image,field)==n,#field)
OFF(opaque,0);OFF(version,8);OFF(width,12);OFF(height,16);OFF(format,20);OFF(flags,24);OFF(colormap_entries,28);OFF(warning_or_error,32);OFF(message,36);
_Static_assert(sizeof(((png_image*)0)->message)==64,"message extent");
_Static_assert(PNG_IMAGE_VERSION==1 && PNG_FORMAT_RGBA==3,"constants");
int main(void) { return png_access_version_number()/10000!=1; }
