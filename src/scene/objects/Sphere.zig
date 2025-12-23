const std = @import("std");
const Object = @import("Object.zig");


const Self = @This();

pub const Opts = struct {
};

radius: usize,

pub fn init() Self {
    return .{
    };
}

pub fn object(self: Self) Object {
    return .{
        .ptr = &self,
        .opts = .{
            .attributes
        },
    };
}
