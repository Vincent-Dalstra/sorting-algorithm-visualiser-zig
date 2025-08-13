//
//
//

const std = @import("std");

// Local
const types = @import("types.zig");

const bubbleSort = @import("bubbleSort.zig").bubbleSort;

pub const table: types.SortingAlgorithm = .{
    .sort = combSort,
    .properties = .{
        .stable = false,
    },
    .info = .{
        .name = "combSort",
        .min = "n*log(n)",
        .avg = "n^2",
        .max = "n^2",
    },
};

pub fn combSort(
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void {
    const length = lengthFn();

    var gapSize = length;
    var sorted = false;

    while (gapSize > 1) {
        gapSize = updateGapValue(gapSize);
        if (gapSize <= 1) break;

        for (0..(length - gapSize)) |i| {
            const order = compareFn(i, (i + gapSize));

            if (order == .gt) {
                swapFn(i, (i + gapSize));
                sorted = false;
            }
        }
    }

    // Finish with bubbleSort
    bubbleSort(
        lengthFn,
        compareFn,
        swapFn,
        markSortedFn,
    );

    return;
}

const shrink_ratio = 1.3;

fn updateGapValue(oldGap: usize) usize {
    var newGap: usize = oldGap;

    // Apparently, the optimal factor is 1.3
    // 1.3333 is pretty close, and means the division is a power of 2
    newGap *= 3;
    newGap /= 4;

    if (newGap <= 1) {
        return 1;
    } else if (newGap == 9 or newGap == 10) {
        return 11;
    } else {
        return newGap;
    }
}
