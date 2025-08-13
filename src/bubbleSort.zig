//
//
//

const std = @import("std");

// Local
const types = @import("types.zig");

pub const table: types.SortingAlgorithm = .{
    .sort = bubbleSort,
    .properties = .{
        .stable = true,
    },
    .info = .{
        .name = "bubbleSort",
        .min = "n",
        .avg = "n^2",
        .max = "n^2",
    },
};

pub fn bubbleSort(
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void {
    const length = lengthFn();

    for (0..length) |sorted| {
        const unsorted = length - sorted;

        var swaps: usize = 0;

        for (0..(unsorted - 1)) |i| {
            const order = compareFn(i, i + 1);

            if (order == .gt) {
                swapFn(i, i + 1);
                swaps += 1;
            }
        }

        markSortedFn(unsorted - 1);

        // Detect already-sorted list and end early
        if (0 == swaps) {
            for (0..unsorted) |i| {
                markSortedFn(i);
            }
            break;
        }
    }
}
