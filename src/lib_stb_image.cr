require "./lib_stb_image/**"

{% if flag?(:win32) %}
  @[Link(ldflags: "#{__DIR__}/lib_stb_image/ext/stb_image.lib")]
{% else %}
  @[Link(ldflags: "#{__DIR__}/lib_stb_image/ext/stb_image.a")]
{% end %}
lib LibSTBImage
end
