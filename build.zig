const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const librw = b.addLibrary(.{
        .name = "rw",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .link_libcpp = true,
        }),
    });
    librw.root_module.addIncludePath(b.path("src"));
    librw.root_module.addCMacro("LODEPNG_NO_COMPILE_CPP", "1");
    librw.root_module.addCMacro("RW_GL3", "1");
    librw.root_module.addCMacro("LIBRW_SDL3", "1");
    librw.root_module.addCMacro(if (optimize == .debug) "DEBUG" else "NDEBUG", "1");

    librw.root_module.linkSystemLibrary("sdl3", .{});
    librw.root_module.linkSystemLibrary("gl", .{});

    librw.root_module.addCSourceFiles(.{
        .root = b.path("src"),
        .files = &librw_cpp_sources,
        .flags = &.{ "-std=c++11", "-fno-strict-aliasing" },
        .language = .cpp,
    });
    librw.root_module.addCSourceFiles(.{
        .root = b.path("src"),
        .files = &.{"gl/glad/glad.c"},
        .flags = &.{"-std=c11"},
    });
    librw.installHeader(b.path("rw.h"), "rw.h");
    librw.installHeadersDirectory(b.path("src"), "src", .{
        .include_extensions = &.{ ".h", ".err" },
    });
    b.installArtifact(librw);
}

const librw_cpp_sources = [_][]const u8{
    "anim.cpp",
    "base.cpp",
    "bmp.cpp",
    "camera.cpp",
    "charset.cpp",
    "clump.cpp",
    "engine.cpp",
    "error.cpp",
    "frame.cpp",
    "geometry.cpp",
    "geoplg.cpp",
    "hanim.cpp",
    "image.cpp",
    "light.cpp",
    "matfx.cpp",
    "pipeline.cpp",
    "plg.cpp",
    "png.cpp",
    "prim.cpp",
    "raster.cpp",
    "render.cpp",
    "skin.cpp",
    "texture.cpp",
    "tga.cpp",
    "tristrip.cpp",
    "userdata.cpp",
    "uvanim.cpp",
    "world.cpp",
    "d3d/d3d.cpp",
    "d3d/d3d8.cpp",
    "d3d/d3d8matfx.cpp",
    "d3d/d3d8render.cpp",
    "d3d/d3d8skin.cpp",
    "d3d/d3d9.cpp",
    "d3d/d3d9matfx.cpp",
    "d3d/d3d9render.cpp",
    "d3d/d3d9skin.cpp",
    "d3d/d3ddevice.cpp",
    "d3d/d3dimmed.cpp",
    "d3d/d3drender.cpp",
    "d3d/xbox.cpp",
    "d3d/xboxmatfx.cpp",
    "d3d/xboxskin.cpp",
    "d3d/xboxvfmt.cpp",
    "gl/gl3.cpp",
    "gl/gl3device.cpp",
    "gl/gl3immed.cpp",
    "gl/gl3matfx.cpp",
    "gl/gl3pipe.cpp",
    "gl/gl3raster.cpp",
    "gl/gl3render.cpp",
    "gl/gl3shader.cpp",
    "gl/gl3skin.cpp",
    "gl/wdgl.cpp",
    "lodepng/lodepng.cpp",
    "ps2/pds.cpp",
    "ps2/ps2.cpp",
    "ps2/ps2device.cpp",
    "ps2/ps2matfx.cpp",
    "ps2/ps2raster.cpp",
    "ps2/ps2skin.cpp",
};
