const std = @import("std");
const cli = @import("cli.zig");

pub fn main() anyerror!u8 {
    var buf: [1024]u8 = undefined;
    var stdout_writer = std.fs.File.stdout().writer(&buf);
    const stdout = &stdout_writer.interface;

    var gpa = std.heap.GeneralPurposeAllocator(.{}).init();
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const config = cli.parse(allocator) catch |err| {
        switch (err) {
            cli.ParseError.help_requested => {
                try cli.printHelp(stdout);
                return 0;
            },
            else => return err,
        }
    };
    try stdout.print("{any}\n", .{config});

    try stdout.flush();

    return 0;
}
