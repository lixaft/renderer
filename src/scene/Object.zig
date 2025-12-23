pub const std = @import("std");

pub fn Attribute(comptime T: type) type {
    return struct {
        const Attribute = @This();

        value: T,
    };
}

pub const Opts = struct {
    attributes: std.StringHashMap(Attribute),
};

const VTable = struct {
    opts: Opts,
};

ptr: *const anyopaque,
vtable: VTable,


pub const AddAttributeError = error {
    wrong_type,
    missing,
};

pub const GetAttributeError = error {
    wrong_type,
    missing,
};

pub const SetAttributeError = error {
    wrong_type,
    missing,
};

pub fn add_attribute(comptime T: type) AddAttributeError!void {
}

pub fn get(comptime T: type, attribute: []const u8) GetAttributeError!T {
}

pub fn set(comptime T: type, attribute: []const u8, value: T) SetAttributeError!void {
}
