// raylib project
//
// (c) Vincent Dalstra
//
//

const std = @import("std");
const rl = @import("raylib");

//------------------------------------------------------------------------------------
// Types
//------------------------------------------------------------------------------------

const KeyType = u32;

const BlockError = error{
    MoveSortedBlock,
};

const BlockState = enum {
    unsorted,
    sorted,
    compare,
    swap,
};

pub const Block = struct {
    key: KeyType,
    //    stableKey: u32,

    state: BlockState,
};

const SortingFunction: type = *const fn (
    lengthFn: *const fn () usize,
    compareFn: *const fn (usize, usize) std.math.Order,
    swapFn: *const fn (usize, usize) void,
    markSortedFn: *const fn (usize) void,
) void;

pub const SortingAlgorithm = struct {
    name: [:0]const u8,
    stable: bool,

    sort: SortingFunction,
};
