ifeq ($(OS),Windows_NT)
# Crystal on Windows links with MSVC's link.exe and the dynamic CRT, so build
# with cl.exe (from a Developer Command Prompt or vcvars). Options use the
# dash form so MSYS make does not rewrite them as paths.
.PHONY: all
all: stb_image.lib

stb_image.lib: stb_image.obj
	lib -nologo -OUT:$@ $^

stb_image.obj: stb_image.c stb_image.h
	cl -nologo -O2 -MD -c $< -Fo$@

.PHONY: clean
clean:
	rm -f stb_image.lib stb_image.obj
else
.PHONY: all
all: stb_image.a

stb_image.a: 	stb_image.o
							ar rcs stb_image.a stb_image.o

.PHONY: clean
clean:
				rm -rf stb_image.a stb_image.o
endif
