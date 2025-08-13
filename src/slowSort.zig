//
//
//

const std = @import("std");

// Local
const types = @import("types.zig");

pub const table: types.SortingAlgorithm = .{
    .sort = slowSort,
    .properties = .{
        .stable = false,
    },
    .info = .{
        .name = "slowSort",
        .min = "n^(log((n)/(2+e))",
        .avg = "n^(log((n)/(2+e))",
        .max = "n^(log((n)/(2+e))",
    },
};

pub fn slowSort(
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void {
    const length = lengthFn();

    const ctx: RecurseCtx = .{
        .compareFn = compareFn,
        .swapFn = swapFn,
    };

    recurse(ctx, 0, length);

    for (0..length) |i| {
        markSortedFn(i);
    }
}

const RecurseCtx = struct {
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
};

fn recurse(
    ctx: RecurseCtx,
    start: usize,
    end: usize,
) void {
    if ((start + 1) == end) // Trivial case
        return;

    const middle = (start + end) / 2;
    recurse(ctx, start, middle); // Sort first half
    recurse(ctx, middle, end); // Sort second half

    // The smallest element will now be at the beginning of one of the two lists
    const order = ctx.compareFn(start, middle);

    // Put the smallest element at the start
    if (order == .gt) {
        ctx.swapFn(start, middle);
    }

    // Sort the remainder
    return recurse(ctx, (start + 1), end);
}
