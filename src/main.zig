// raylib project
//
// (c) Vincent Dalstra
//
//

const std = @import("std");
const rl = @import("raylib");

const types = @import("types.zig");
const Block = types.Block;

const bubbleSort = @import("bubbleSort.zig").table;
const selectionSort = @import("selectionSort.zig").table;
const insertionSort = @import("insertionSort.zig").table;
const gnomeSort = @import("gnomeSort.zig").table;
const combSort = @import("combSort.zig").table;
const heapSort = @import("heapSort.zig").table;

const algorithms: [6]types.SortingAlgorithm = .{
    heapSort,
    combSort,
    bubbleSort,
    insertionSort,
    selectionSort,
    gnomeSort,
};

// Joke algorithms
const slowSort = @import("slowSort.zig").table;

const jokeAlgorithms: [1]types.SortingAlgorithm = .{
    slowSort,
};

//------------------------------------------------------------------------------------
// Types
//-----------------------------------------------------------------------------------

const CheckWorkError = error{
    notInOrder,
};

//------------------------------------------------------------------------------------
// Settings
//------------------------------------------------------------------------------------

const SCALE: comptime_int = 2;

const BACKGROUND_COLOR: rl.Color = .black;

const BLOCK_COLOR: rl.Color = .ray_white;
const COMPARISON_COLOR: rl.Color = .blue;
const SWAP_COLOR: rl.Color = .red;
const SORTED_COLOR: rl.Color = .green;

const FRAMES_PER_SECOND = 120;
const NUM_BLOCKS = 50;
// const NUM_BLOCKS = 100;

//------------------------------------------------------------------------------------
// Global Variables Declaration
//------------------------------------------------------------------------------------

var screenWidth: u32 = 800 * SCALE;
var screenHeight: u32 = 450 * SCALE;

var frame: u64 = 0;
var comparisons: u64 = undefined;
var swaps: u64 = undefined;

var blocks: [NUM_BLOCKS]Block = undefined;

var currentAlgorithm: types.SortingAlgorithm = undefined;

//------------------------------------------------------------------------------------
// Program main entry point
//------------------------------------------------------------------------------------

pub fn main() anyerror!void {
    // Initialization
    //--------------------------------------------------------------------------------------

    rl.setConfigFlags(.{
        .msaa_4x_hint = true,
        .vsync_hint = true,
        .window_resizable = true,
    });

    rl.initWindow(@intCast(screenWidth), @intCast(screenHeight), "Comparison sorting algorithms");
    defer rl.closeWindow(); // Close window and OpenGL context

    rl.setTargetFPS(FRAMES_PER_SECOND); // Set our game to run at 60 frames-per-second
    //--------------------------------------------------------------------------------------

    // Main game loop
    while (!rl.windowShouldClose()) { // Detect window close button or ESC key

        // Hey look, array concatenation operator coming in handy!
        for (algorithms ++ jokeAlgorithms) |algorithm| {
            currentAlgorithm = algorithm;

            initArray();
            algorithm.sort(&length, &compare, &swap, &markSorted);
            try checkWork();
        }
    }
}

fn initArray() void {
    // Initialise values;
    comparisons = 0;
    swaps = 0;

    // Even distribution of block keys, all unique
    for (&blocks, 1..) |*block, i| {
        block.key = @intCast(i);
        block.state = .unsorted;
    }

    // Randomise block order
    var prng = std.Random.DefaultPrng.init(1337);

    const IndexType = u32; // See explanation in std.Random.shuffleIndex
    std.Random.DefaultPrng.random(&prng).shuffleWithIndex(Block, &blocks, IndexType);

    return;
}

fn clearTempStates() void {
    for (&blocks) |*block| {
        if (block.state == .compare or block.state == .swap) {
            block.state = .unsorted;
        }
    }
}

// Compare elements at indexes
fn compare(a: usize, b: usize) std.math.Order {
    clearTempStates();

    comparisons += 1;

    blocks[a].state = .compare;
    blocks[b].state = .compare;

    drawFrame();

    if (blocks[a].key == blocks[b].key) {
        return .eq;
    } else if (blocks[a].key < blocks[b].key) {
        return .lt;
    } else if (blocks[a].key > blocks[b].key) {
        return .gt;
    } else {
        unreachable;
    }
}

fn swap(a: usize, b: usize) void {
    clearTempStates();

    swaps += 1;

    blocks[a].state = .swap;
    blocks[b].state = .swap;

    const temp = blocks[a];
    blocks[a] = blocks[b];
    blocks[b] = temp;

    // Draw after they're swapped. Looks better?
    drawFrame();
}

fn markSorted(index: usize) void {
    blocks[index].state = .sorted;
}

fn length() usize {
    return blocks.len;
}

fn checkWork() CheckWorkError!void {

    // Delay for a second or two
    const delaySeconds = 2;
    const delayFrames = delaySeconds * FRAMES_PER_SECOND;
    for (0..delayFrames) |_| {
        drawFrame();
    }

    var prevBlock: Block = blocks[0];
    for (blocks[1..]) |block| {
        if (block.key < prevBlock.key) {
            return CheckWorkError.notInOrder;
        }
        prevBlock = block;
    }
    return;
}

fn drawFrame() void {

    // Update screen size when user adjust it
    screenHeight = @intCast(rl.getScreenHeight());
    screenWidth = @intCast(rl.getScreenWidth());

    rl.beginDrawing();
    defer rl.endDrawing();
    defer frame += 1;

    rl.clearBackground(BACKGROUND_COLOR);

    const fscreenWidth: f32 = @floatFromInt(screenWidth);
    const fscreenHeight: f32 = @floatFromInt(screenHeight);

    for (blocks, 0..) |block, i| {
        const blockWidth = fscreenWidth / NUM_BLOCKS;
        const blockHeight = @as(f32, @floatFromInt(block.key)) * (fscreenHeight / NUM_BLOCKS);

        const x: f32 = @as(f32, @floatFromInt(i)) * blockWidth;
        const y: f32 = fscreenHeight - blockHeight;

        const color = switch (block.state) {
            .unsorted => BLOCK_COLOR,
            .sorted => SORTED_COLOR,
            .compare => COMPARISON_COLOR,
            .swap => SWAP_COLOR,
        };
        rl.drawRectangle(@intFromFloat(x), @intFromFloat(y), @intFromFloat(blockWidth), @intFromFloat(blockHeight), color);
        rl.drawRectangleLines(@intFromFloat(x), @intFromFloat(y), @intFromFloat(blockWidth), @intFromFloat(blockHeight), .black);

        drawScore();
    }
}

fn drawScore() void {
    rl.drawText(
        rl.textFormat("COMP: %4i", .{comparisons}),
        (10 * SCALE),
        (10 * SCALE),
        (20 * SCALE),
        .ray_white,
    );

    rl.drawText(
        rl.textFormat("SWAP: %4i", .{swaps}),
        (10 * SCALE),
        (30 * SCALE),
        (20 * SCALE),
        .ray_white,
    );

    rl.drawText(
        rl.textFormat("BLOCKS: %4i", .{@as(u32, NUM_BLOCKS)}),
        (160 * SCALE),
        (10 * SCALE),
        (20 * SCALE),
        .ray_white,
    );

    rl.drawText(
        rl.textFormat("FRATE: %4i", .{@as(u32, FRAMES_PER_SECOND)}),
        (160 * SCALE),
        (30 * SCALE),
        (20 * SCALE),
        .ray_white,
    );

    {
        rl.drawText(
            rl.textFormat(currentAlgorithm.info.name, .{}),
            (10 * SCALE),
            (50 * SCALE),
            (20 * SCALE),
            .ray_white,
        );
    }

    {
        const target = currentAlgorithm.info.min;

        var buf: [256]u8 = undefined;
        var i: usize = 0;
        for (target) |c| {
            buf[i] = c;
            i += 1;
        }

        buf[i] = 0;

        rl.drawText(
            rl.textFormat("min: %s", .{&buf}),
            (10 * SCALE),
            (70 * SCALE),
            (20 * SCALE),
            .ray_white,
        );
    }

    {
        const target = currentAlgorithm.info.avg;

        var buf: [256]u8 = undefined;
        var i: usize = 0;
        for (target) |c| {
            buf[i] = c;
            i += 1;
        }

        buf[i] = 0;

        rl.drawText(
            rl.textFormat("avg: %s", .{&buf}),
            (10 * SCALE),
            (90 * SCALE),
            (20 * SCALE),
            .ray_white,
        );
    }

    {
        const target = currentAlgorithm.info.max;

        var buf: [256]u8 = undefined;
        var i: usize = 0;
        for (target) |c| {
            buf[i] = c;
            i += 1;
        }

        buf[i] = 0;

        rl.drawText(
            rl.textFormat("max: %s", .{&buf}),
            (10 * SCALE),
            (110 * SCALE),
            (20 * SCALE),
            .ray_white,
        );
    }
}
