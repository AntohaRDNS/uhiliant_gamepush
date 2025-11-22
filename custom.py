# default template size  42 MB
# scons target=template_release profile=custom.py threads=no tools=no platform=web

# build settings
target="template_release"
platform="web"
arch="wasm32"
threads="no"                          # if on -> ERROR: Unhandled rejection: SharedArrayBuffer is not defined  
tools="no"
dlink_enabled="no"                    # Enable WebAssembly dynamic linking (GDExtension support). Produces bigger binaries (yes|no)

dev_build="no"                        # Developer build with dev-only debugging code (DEV_ENABLED) (yes|no)
use_static_cpp="yes"
debug_symbols="no"

# linkflags=""                          # Custom flags for the linker
# initial_memory=32                     # Initial WASM memory (in MiB)
# stack_size=5120                       # WASM stack size (in KiB)
# default_pthread_stack_size=2048       # WASM pthread default stack size (in KiB)
# use_closure_compiler="no"             # Use closure compiler to minimize JavaScript code (yes|no) default="no" 
# no_editor_splash="yes"                # Don't use the custom splash screen for the editor (yes|no)

# web temaplate options -----------------------------------------------------
optimize="size_extra"                 # SIZE SAVE  -2.9 MB auto|none|custom|debug|speed|speed_trace|size|size_extra
javascript_eval="yes"
lto="full"                            # (none|auto|thin|full)

# disable ALL modules ------------------------------------------------------
# modules_enabled_by_default="no"     # If no, disable all modules except ones explicitly enabled (yes|no)

# global
# deprecated="no"                       # RuntimeError: Aborted(free() called but not included in the build - add `_free` to EXPORTED_FUNCTIONS)                                      # SIZE SAVE    -0.7 MB
# graphite="yes"                        # Enable SIL Graphite smart fonts support (yes|no)
# module_gdscript_enabled="yes"         # Enable module 'gdscript' (yes|no)
module_regex_enabled="no"             # Enable module 'regex' (yes|no)
# module_glslang_enabled="yes"          # Enable module 'glslang' (yes|no)
# module_mono_enabled="no"              # Enable module 'mono' (yes|no)
# module_interactive_music_enabled="yes"# Enable module 'interactive_music' (yes|no)
# module_jolt_physics_enabled="no"      # Enable module 'jolt_physics' (yes|no)
# module_noise_enabled="yes"            # Enable module 'noise' (yes|no)
# module_raycast_enabled="no"           # Enable module 'raycast' (yes|no)

# text server ---------------------------------------------------------------
# disable advanced text server        # SIZE SAVE   -2.0 MB
module_text_server_adv_enabled = "no"  
# enable simple text server
module_text_server_fb_enabled ="yes"

# advanced GUI --------------------------------------------------------------
disable_advanced_gui = "no"           # SIZE SAVE    -1.7 MB # disable rich text label !

# TEST ???????????????????????????????????????????????????????????????????????????????????????????????  SAVE 7.1 MB
# # api
# vulkan="no"                           # Enable the vulkan rendering driver (yes|no)
# use_volk="no"                         # Use the volk library to load the Vulkan loader dynamically (yes|no)
# d3d12="no"                            # Enable the Direct3D 12 rendering driver on supported platforms (yes|no)
# opengl3="yes"                         # Enable the OpenGL/GLES3 rendering driver (yes|no)
# # metal="no"                          # Enable the Metal rendering driver on supported platforms (Apple arm64 only) (yes|no)

# disable_exceptions="yes"              # Force disabling exception handling code (yes|no) # Error if no error: DISABLE_EXCEPTION_THROWING was set (likely due to -fno-exceptions), which means no C++ exception throwing support code is linked in, but such support is required by symbol '__cxa_throw'. Either do not set DISABLE_EXCEPTION_THROWING


# #2D
# disable_physics_2d="no"               # Disable 2D physics nodes and server (yes|no)
# module_godot_physics_2d_enabled="yes" # Enable module 'godot_physics_2d' (yes|no)
# disable_navigation_2d="yes"           # Disable 2D navigation features (yes|no)
# module_navigation_2d_enabled="no"     # Enable module 'navigation_2d' (yes|no)
# builtin_rvo2_2d="no"                  # Use the built-in RVO2 2D library (yes|no)

# #3D
# disable_3d="yes"                      # SIZE SAVE  -7.6 MB
# disable_physics_3d="yes"              # Disable 3D physics nodes and server (yes|no)
# module_godot_physics_3d_enabled="no"  # Enable module 'godot_physics_3d' (yes|no)
# disable_navigation_3d="yes"           # Disable 3D navigation features (yes|no)
# module_navigation_3d_enabled="no"     # Enable module 'navigation_3d' (yes|no)
# builtin_rvo2_3d="no"                  # Use the built-in RVO2 3D library (yes|no)
# module_csg_enabled="no"               # Enable module 'csg' (yes|no) Constructive Solid Geometry
# module_gridmap_enabled="no"           # Enable module 'gridmap' (yes|no)
# module_lightmapper_rd_enabled="no"    # Enable module 'lightmapper_rd' (yes|no)
# module_meshoptimizer_enabled="no"     # Enable module 'meshoptimizer' (yes|no)
# builtin_openxr="no"                   # Use the built-in OpenXR library (yes|no)
# module_openxr_enabled="no"            # Enable module 'openxr' (yes|no)
# module_vhacd_enabled="no"             # Enable module 'vhacd' (yes|no) # The V-HACD library decomposes a 3D surface into a set of near convex parts

# module_mobile_vr_enabled="no"         # Enable module 'mobile_vr' (yes|no)
# disable_xr="yes"                      # Disable XR nodes and server (yes|no)
# builtin_certs="yes"                   # Use the built-in SSL certificates bundles (yes|no)
# builtin_pcre2="yes"                   # Use the built-in PCRE2 library (yes|no) Regular Expression
# builtin_pcre2_with_jit="yes"          # Use JIT compiler for the built-in PCRE2 library (yes|no)
# builtin_recastnavigation="no"         # Use the built-in Recast navigation library (yes|no)
# module_camera_enabled="no"            # Enable module 'camera' (yes|no)
# module_cvtt_enabled="no"              # Enable module 'cvtt' (yes|no) Convection Texture Tools are an enhanced fork of Microsoft's DirectX Texture Library (DirectXTex).
# minizip="no"                          # Enable ZIP archive support using minizip (yes|no)
# xaudio2="no"                          # Enable the XAudio2 audio driver on supported platforms (yes|no)
# module_etcpak_enabled="yes"           # Enable module 'etcpak' (yes|no) # The fastest ETC compressor on the planet
# module_ktx_enabled="yes"              # Enable module 'ktx' (yes|no) # KTX (Khronos Texture) is a lightweight container for textures for OpenGL®, Vulkan® and other GPU APIs

# # ??
# accesskit="no"                        # Use AccessKit C SDK (yes|no)
# builtin_clipper2="yes"                # Use the built-in Clipper2 library (yes|no)
# builtin_embree="yes"                  # Use the built-in Embree library (yes|no)
# builtin_enet="yes"                    # Use the built-in ENet library (yes|no)
# module_msdfgen_enabled="yes"          # Enable module 'msdfgen' (yes|no) Multi-channel signed distance field generator
# builtin_msdfgen="yes"                 # Use the built-in MSDFgen library (yes|no)
# builtin_glslang="yes"                 # Use the built-in glslang library (yes|no)
# builtin_graphite="yes"                # Use the built-in Graphite library (yes|no)
# builtin_harfbuzz="yes"                # Use the built-in HarfBuzz library (yes|no)
# builtin_icu4c="yes"                   # Use the built-in ICU library (yes|no)
# builtin_wslay="no"                    # Use the built-in wslay library (yes|no) The WebSocket library
# builtin_mbedtls="yes"                 # Use the built-in mbedTLS library (yes|no) Mbed TLS is a C library that implements cryptographic primitives, X.509 certificate manipulation and the SSL/TLS and DTLS protocols
# builtin_miniupnpc="yes"               # Use the built-in miniupnpc library (yes|no)
# builtin_xatlas="yes"                  # Use the built-in xatlas library (yes|no)
# builtin_zlib="yes"                    # Use the built-in zlib library (yes|no)
# builtin_zstd="yes"                    # Use the built-in Zstd library (yes|no)
# module_astcenc_enabled="yes"          # Enable module 'astcenc' (yes|no) Adaptive Scalable Texture Compression (ASTC) Encoder,
# module_basis_universal_enabled="no"   # Enable module 'basis_universal' (yes|no) # An LDR/HDR portable GPU compressed texture transcoding system.
# module_bcdec_enabled="yes"            # Enable module 'bcdec' (yes|no) # Small header-only C library to decompress any BC compressed image inspired by incredible stb libaries
# module_betsy_enabled="yes"            # Enable module 'betsy' (yes|no) # Betsy aims to be a GPU compressor for various modern GPU compression formats such as BC6H, purposedly written in GLSL so that it can be easily incorporated into OpenGL and Vulkan projects.
# module_dds_enabled="yes"              # Enable module 'dds' (yes|no)
# module_mbedtls_enabled="yes"          # Enable module 'mbedtls' (yes|no) #  Mbed TLS is a C library that implements cryptographic primitives, X.509 certificate manipulation and the SSL/TLS and DTLS protocols. Its small code footprint makes it suitable for embedded systems.
# module_xatlas_unwrap_enabled="no"     # Enable module 'xatlas_unwrap' (yes|no)
# #brotli="no"                          # Enable Brotli for decompression and WOFF2 fonts support. Отлючение вызывает ошибку
# #builtin_brotli="no"                  # Use the built-in Brotli library (yes|no)
# module_zip_enabled="no"               # Enable module 'zip' (yes|no)

# # file formats
# builtin_libjpeg_turbo="yes"           # Use the built-in libjpeg-turbo library (yes|no)
# builtin_libogg="yes"                  # Use the built-in libogg library (yes|no)
# builtin_libpng="yes"                  # Use the built-in libpng library (yes|no)
# builtin_libtheora="yes"               # Use the built-in libtheora library (yes|no)
# builtin_libvorbis="yes"               # Use the built-in libvorbis library (yes|no)
# builtin_libwebp="no"                  # Use the built-in libwebp library (yes|no)
# module_hdr_enabled="no"               # Enable module 'hdr' (yes|no)
# module_tinyexr_enabled="no"           # Enable module 'tinyexr' (yes|no)
# module_jpg_enabled="yes"              # Enable module 'jpg' (yes|no)
# module_bmp_enabled="no"               # Enable module 'bmp' (yes|no)
# module_webp_enabled="no"              # Enable module 'webp' (yes|no)
# builtin_freetype="yes"                # Use the built-in FreeType library (yes|no)
# module_freetype_enabled="yes"         # Enable module 'freetype' (yes|no)
# module_fbx_enabled="no"               # Enable module 'fbx' (yes|no)
# module_svg_enabled="no"               # Enable module 'svg' (yes|no)
# module_gltf_enabled="no"              # Enable module 'gltf' (yes|no)
# module_minimp3_enabled="yes"          # Enable module 'minimp3' (yes|no)
# minimp3_extra_formats="yes"           # default=no Build minimp3 with MP1/MP2 decoding support (yes|no)
# module_ogg_enabled="yes"              # Enable module 'ogg' (yes|no)
# module_tga_enabled="no"               # Enable module 'tga' (yes|no)
# module_theora_enabled="no"            # Enable module 'theora' (yes|no) # Theora is a free lossy video compression format
# module_vorbis_enabled="yes"           # Enable module 'vorbis' (yes|no)

# # web
# module_enet_enabled="no"              # Enable module 'enet' (yes|no) # ENet's purpose is to provide a relatively thin, simple and robust network communication layer on top of UDP (User Datagram Protocol). The primary feature it provides is optional reliable, in-order delivery of packets.
# module_jsonrpc_enabled="no"           # Enable module 'jsonrpc' (yes|no) A light weight remote procedure call protocol
# module_upnp_enabled="no"              # Enable module 'upnp' (yes|no) # The Portable SDK for UPnP™ Devices is an SDK for development of UPnP device and control point applications. 
# module_multiplayer_enabled="no"       # Enable module 'multiplayer' (yes|no)
# module_webrtc_enabled="no"            # Enable module 'webrtc' (yes|no)
# module_websocket_enabled="no"         # Enable module 'websocket' (yes|no)
# module_webxr_enabled="no"             # Enable module 'webxr' (yes|no)






























