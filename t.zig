const std = @import("std");
const ren = @import("ren");
const alloc = std.testing.allocator;


const sphere = ren.scene.Sphere.init(.{
    .radius = 5,
});
const radius = sphere.set(usize, "radius", 10);

const scene = ren.scene.Scene.init(.{});
scene.root.add_object(alloc, "/sphere", sphere.object());


Vec3.add(.{1, 8, 4}).sub(.{2, 2, 2})
