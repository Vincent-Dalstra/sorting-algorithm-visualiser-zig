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

    pub fn swap(self: *Block, other: *Block) BlockError!void {
        if (self.state == .sorted or other.state == .sorted) {
            return BlockError.MoveSortedBlock;
        }

        // Colour
        self.state = .swap;
        other.state = .swap;

        rawSwap(self, other);
    }

    pub fn rawSwap(self: *Block, other: *Block) BlockError!void {
        const temp = self.*;
        self.* = other.*;
        other.* = temp;
    }

    pub fn compare(a: Block, b: Block) std.math.Order {
        if (a.state == .sorted or b.state == .sorted) {
            return BlockError.MoveSortedBlock;
        }

        // Colour
        a.state = .compare;
        b.state = .compare;

        return rawCompare(a, b);
    }
    pub fn rawCompare(a: Block, b: Block) std.math.Order {
        return a.key.order(b);
    }
};
