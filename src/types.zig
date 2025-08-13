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

pub const algorithmProperties = struct {
    stable: bool,
};

pub const algorithmInfo = struct {
    name: [:0]const u8,
    min: [:0]const u8 = "",
    avg: [:0]const u8 = "",
    max: [:0]const u8 = "",
};

pub const SortingAlgorithm = struct {
    sort: SortingFunction,
    properties: algorithmProperties,
    info: algorithmInfo,
};
