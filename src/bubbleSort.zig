//
//
//

const std = @import("std");

pub fn bubbleSort(
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void {
    const length = lengthFn();

    for (0..length) |sorted| {
        const unsorted = length - sorted;
        for (0..(unsorted - 1)) |i| {
            const order = compareFn(i, i + 1);

            if (order == .gt) {
                swapFn(i, i + 1);
            }
        }

        markSortedFn(unsorted - 1);
    }
}
