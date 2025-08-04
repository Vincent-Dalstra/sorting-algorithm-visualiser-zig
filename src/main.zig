// raylib project
//
// (c) Vincent Dalstra
//
//

const std = @import("std");
const rl = @import("raylib");

const types = @import("types.zig");
const Block = types.Block;

//------------------------------------------------------------------------------------
// Types
//-----------------------------------------------------------------------------------

//------------------------------------------------------------------------------------
// Settings
//------------------------------------------------------------------------------------

const SCALE: comptime_int = 1;

const BACKGROUND_COLOR: rl.Color = .light_gray;

const BLOCK_COLOR: rl.Color = .gray;
const COMPARISON_COLOR: rl.Color = .yellow;
const SWAP_COLOR: rl.Color = .red;
const SORTED_COLOR: rl.Color = .green;

const NUM_BLOCKS = 100;

//------------------------------------------------------------------------------------
// Global Variables Declaration
//------------------------------------------------------------------------------------

var screenWidth: u32 = 800 * SCALE;
var screenHeight: u32 = 450 * SCALE;

var comparisons: u64 = 0;
var swaps: u64 = 0;

var blocks: [100]Block = undefined;

//------------------------------------------------------------------------------------
// Program main entry point
//------------------------------------------------------------------------------------

pub fn main() anyerror!void {
    // Initialization
    //--------------------------------------------------------------------------------------

    rl.initWindow(@intCast(screenWidth), @intCast(screenHeight), "Comparison sorting algorithms");
    defer rl.closeWindow(); // Close window and OpenGL context

    rl.setTargetFPS(60); // Set our game to run at 60 frames-per-second
    //--------------------------------------------------------------------------------------

    initArray();

    // Main game loop
    while (!rl.windowShouldClose()) { // Detect window close button or ESC key
        // Update
        //----------------------------------------------------------------------------------
        // TODO: Update your variables here
        //----------------------------------------------------------------------------------

        // Draw
        //----------------------------------------------------------------------------------
        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(.white);

        rl.drawText("Congrats! You created your first window!", 190, 200, 20, .light_gray);
        //----------------------------------------------------------------------------------
    }
}

fn initArray() void {
    // Initialise values;
    for (&blocks, 0..) |*block, i| {
        block.key = @intCast(i);
        block.state = .unsorted;
    }

    // Randomise order
    var prng = std.Random.DefaultPrng.init(1337);

    const IndexType = u32; // See explanation in std.Random.shuffleIndex
    std.Random.DefaultPrng.random(&prng).shuffleWithIndex(Block, &blocks, IndexType);

    // Debug
    for (blocks) |block| {
        std.debug.print("{}\n", .{block.key});
    }

    return;
}
