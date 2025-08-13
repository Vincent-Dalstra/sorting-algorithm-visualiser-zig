//
//
//

const std = @import("std");

// Local
const types = @import("types.zig");

pub const table: types.SortingAlgorithm = .{
    .name = "selectionSort",
    .stable = false,
    .sort = selectionSort,
};

pub fn selectionSort(
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void {
    const length = lengthFn();

    for (0..length) |sorted| {
        // const unsorted = length - sorted;

        var smallest = sorted;
        for ((sorted + 1)..(length)) |i| {
            const order = compareFn(smallest, i);

            if (order == .gt) {
                smallest = i;
            }
        }

        swapFn(sorted, smallest);
        markSortedFn(sorted);
    }
}
