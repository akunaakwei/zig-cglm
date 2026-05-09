const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const linkage = b.option(std.builtin.LinkMode, "linkage", "Linkage type for the library") orelse .static;

    const cglm_dep = b.dependency("cglm", .{});

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    mod.addIncludePath(cglm_dep.path("include"));
    if (linkage == .dynamic) {
        mod.addCMacro("CGLM_EXPORTS", "1");
    } else {
        mod.addCMacro("CGLM_STATIC", "1");
    }
    mod.addCSourceFiles(.{
        .root = cglm_dep.path("src"),
        .files = &sources,
    });

    const lib = b.addLibrary(.{
        .name = "cglm",
        .root_module = mod,
        .linkage = linkage,
    });
    lib.installHeadersDirectory(cglm_dep.path("include/cglm"), "cglm", .{});
    b.installArtifact(lib);
}

const sources = .{
    "euler.c",
    "affine.c",
    "io.c",
    "quat.c",
    "cam.c",
    "vec2.c",
    "ivec2.c",
    "vec3.c",
    "ivec3.c",
    "vec4.c",
    "ivec4.c",
    "mat2.c",
    "mat2x3.c",
    "mat2x4.c",
    "mat3.c",
    "mat3x2.c",
    "mat3x4.c",
    "mat4.c",
    "mat4x2.c",
    "mat4x3.c",
    "plane.c",
    "noise.c",
    "frustum.c",
    "box.c",
    "aabb2d.c",
    "project.c",
    "sphere.c",
    "ease.c",
    "curve.c",
    "bezier.c",
    "ray.c",
    "affine2d.c",
    "clipspace/ortho_lh_no.c",
    "clipspace/ortho_lh_zo.c",
    "clipspace/ortho_rh_no.c",
    "clipspace/ortho_rh_zo.c",
    "clipspace/persp_lh_no.c",
    "clipspace/persp_lh_zo.c",
    "clipspace/persp_rh_no.c",
    "clipspace/persp_rh_zo.c",
    "clipspace/view_lh_no.c",
    "clipspace/view_lh_zo.c",
    "clipspace/view_rh_no.c",
    "clipspace/view_rh_zo.c",
    "clipspace/project_no.c",
    "clipspace/project_zo.c",
};
