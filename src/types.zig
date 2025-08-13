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
