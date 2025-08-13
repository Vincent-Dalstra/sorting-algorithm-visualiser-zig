//
//
//

const std = @import("std");

// Local
const types = @import("types.zig");

pub const table: types.SortingAlgorithm = .{
    .sort = heapSort,
    .properties = .{
        .stable = false,
    },
    .info = .{
        .name = "heapSort",
        .min = "n*log(n)",
        .avg = "n*log(n)",
        .max = "n*log(n)",
    },
};

fn heapSort(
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

    heapify(ctx, length);

    var end = length;

    while (end > 0) {
        end -= 1;

        ctx.swapFn(0, end);
        markSortedFn(end);

        siftDown(ctx, 0, end);
    }
}

const RecurseCtx = struct {
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
};

fn heapify(
    ctx: RecurseCtx,
    length: usize,
) void {
    // start is initialised to the first leaf node
    const lastEl = (length - 1);
    var start = parent(lastEl) + 1;

    while (start > 0) {
        start -= 1;
        siftDown(ctx, start, length);
    }
}

/// Repair the heap rooted at \p root, assuming its children are valid heaps
fn siftDown(
    ctx: RecurseCtx,
    root: usize,
    end: usize,
) void {

    // While the root has at least one child...
    while (hasLeftChild(root, end)) {
        var child = leftChild(root);

        // If there is a right child, and the child is greater...
        if (hasRightChild(root, end)) {
            if (ctx.compareFn(rightChild(root), child) == .gt) {
                child = rightChild(root);
            }
        }

        if (ctx.compareFn(root, child) == .lt) {
            ctx.swapFn(root, child);
            return siftDown(ctx, child, end);
        } else {
            // Root has largest elements. Combined with assumption of valid children...
            return;
        }
    }
}

fn hasLeftChild(root: usize, end: usize) bool {
    return (leftChild(root) < end);
}

fn hasRightChild(root: usize, end: usize) bool {
    return (rightChild(root) < end);
}

fn leftChild(i: usize) usize {
    return ((2 * i) + 1);
}

fn rightChild(i: usize) usize {
    return ((2 * i) + 2);
}

fn parent(i: usize) usize {
    return @divFloor((i - 1), 2);
}
