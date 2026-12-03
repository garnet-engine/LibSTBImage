# LibSTBImage

Crystal bindings for [stb_image](https://github.com/nothings/stb#stb_libs).

## Installation

Add this to your application's `shard.yml`:

```yaml
dependencies:
  lib_stb_image:
    github: calebuharrison/LibSTBImage
```

Install your dependencies:
```sh
shards install
```

### Native library

The shard's postinstall (`make -C src/lib_stb_image/ext`) compiles
`stb_image.c` into a static library that the bindings link:

- **macOS / Linux:** `stb_image.a`, built with the system C compiler and `ar`.
- **Windows (x64, MSVC):** `stb_image.lib`, built with `cl` and `lib` against
  the dynamic CRT (`/MD`), as Crystal's `link.exe` expects. Run it from a
  Developer Command Prompt (or after `vcvars64.bat`) with GNU make on `PATH`
  (`choco install make`, or MSYS2's `pacman -S make`).

## Usage

Garnet callers can use `Garnet::Graphics::STBDecoder` from `garnet-graphics-stb`
to get a managed RGBA8 image and enforce encoded and decoded size limits. Direct
FFI callers own the allocation returned by `LibSTBImage.load`. Check for a null
pointer and release successful results with `LibSTBImage.image_free` after the
last consumer has finished reading them. A Crystal slice of these bytes borrows
the allocation and is valid only until it is freed.

```crystal
require "lib_stb_image"

image_data = LibSTBImage.load("path/to/image/file", out width, out height, out source_channels, LibSTBImage::Channels::Default)
raise IO::Error.new("Could not decode image") if image_data.null?

begin
  puts "#{width} × #{height} pixels with #{source_channels} source channels"
ensure
  LibSTBImage.image_free(image_data.as(Void*))
end
```

Specify a non-default output channel count to request conversion. The output
parameter *source_channels* describes the encoded image's channels. See the
[stb_image API comments](https://github.com/nothings/stb/blob/master/stb_image.h)
for the native function contracts.

## Contributing

1. Fork it ( https://github.com/calebuharrison/lib_stb_image/fork )
2. Create your feature branch (git checkout -b my-new-feature)
3. Commit your changes (git commit -am 'Add some feature')
4. Push to the branch (git push origin my-new-feature)
5. Create a new Pull Request

## Contributors

- [calebuharrison](https://github.com/calebuharrison) Caleb Uriah Harrison - creator, maintainer
