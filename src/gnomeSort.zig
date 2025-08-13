//
//
//

const std = @import("std");

// Local
const types = @import("types.zig");

pub const table: types.SortingAlgorithm = .{
    .sort = gnomeSort,
    .properties = .{
        .stable = true,
    },
    .info = .{
        .name = "gnomeSort",
        .min = "n",
        .avg = "n^2",
        .max = "n^2",
    },
};

pub fn gnomeSort(
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void {
    const length = lengthFn();

    var pos: usize = 1;

    while (pos < length) {
        if (pos == 0) {
            pos += 1;
        } else {
            const order = compareFn(pos - 1, pos);
            if (order == .lt) {
                pos += 1;
            } else {
                swapFn(pos - 1, pos);
                pos -= 1;
            }
        }
    }

    for (0..length) |i| {
        markSortedFn(i);
    }
}
