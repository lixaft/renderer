const std = @import("std");
const ren = @import("ren");
const alloc = std.testing.allocator;


const obj = ren.scene.Sphere{
    .radius = 5,
};
const radius = obj.get(usize, "radius");

const scene = ren.scene.Scene{};
scene.add_object(alloc, "/sphere", &obj);
