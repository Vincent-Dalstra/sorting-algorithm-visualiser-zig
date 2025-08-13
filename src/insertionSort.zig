//
//
//

const std = @import("std");

// Local
const types = @import("types.zig");

pub const table: types.SortingAlgorithm = .{
    .sort = insertionSort,
    .properties = .{
        .stable = true,
    },
    .info = .{
        .name = "insertionSort",
        .min = "n",
        .avg = "n^2",
        .max = "n^2",
    },
};

pub fn insertionSort(
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void {
    const length = lengthFn();

    for (0..length) |sorted| {
        const next = sorted;

        for (0..next) |position| {
            const order = compareFn(next, position);
            if (order == .lt) {
                for (position..(next)) |i| {
                    swapFn(i, next);
                }

                break;
            }
        }
    }

    for (0..length) |i| {
        markSortedFn(i);
    }
}
