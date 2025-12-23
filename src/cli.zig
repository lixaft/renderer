const std = @import("std");

const Config = @import("Config.zig");

const HELP_MSG =
    \\Usage: ren INPUT OUTPUT [options]
    \\
    \\Arguments
    \\  input                   The LUA file to use as source
    \\  output                  The output image
    \\
    \\Image Options
    \\  -w, --width SIZE        The width to use for rendered image (in pixel)
    \\  -h, --height SIZE       The height to use for the rendered image (in pixel)
    \\
    \\Render Options
    \\  -s, --samples NUMBER    The number of samples to be used
    \\
    \\Other Options
    \\  -v, --version           Show the current version and exit
    \\  -h, --help              Show this message and exit
    \\
;

const VERSION_MSG = "0.0.0";

pub fn printHelp(writer: *std.io.Writer) !void {
    _ = try writer.write(HELP_MSG);
    try writer.flush();
}

pub const ParseError = error{
    help_requested,
    invalid_usage,
    invalid_value,
    other,
};


inline fn is_flag(value: []const u8, args: anytype) bool {
    if (@typeInfo(@TypeOf(args)) != .@"struct") {
        @compileError("expected tuple or struct argument, found " ++ @typeName(@TypeOf(args)));
    }

    inline for (args) |arg|  {
        if (std.mem.eql(u8, value, arg)) {
            return true;
        }
    }

    return false;
}

pub fn parse(allocator: std.mem.Allocator) ParseError!Config {
    var cfg = Config{};

    var it = std.process.argsWithAllocator(allocator) catch {
        return ParseError.other;
    };
    defer it.deinit();

    // Skip executable.
    _ = it.next();

    while (it.next()) |arg| {
        if (!std.mem.startsWith(u8, arg, "-")) {
            if (std.mem.eql(u8, cfg.input, "")) {
                cfg.input = arg;
            } else if (std.mem.eql(u8, cfg.output, "")) {
                cfg.output = arg;
            } else {
                return ParseError.invalid_usage;
            }
        }

        if (is_flag(arg, .{"-h", "--help"})) {
            return ParseError.help_requested;
        }

        if (is_flag(arg, .{"-w", "--width"})) {
            if (it.next()) |raw| {
                cfg.width = std.fmt.parseInt(usize, raw, 10) catch {
                    return ParseError.invalid_value;
                };
            } else {
                return ParseError.invalid_usage;
            }
        }

        if (is_flag(arg, .{"-h", "--height"})) {
            if (it.next()) |raw| {
                cfg.width = std.fmt.parseInt(usize, raw, 10) catch {
                    return ParseError.invalid_value;
                };
            } else {
                return ParseError.invalid_usage;
            }
        }
    }

    return cfg;
}
