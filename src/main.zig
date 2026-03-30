const rl = @import("raylib");
const std = @import("std");

// options
const frame_rate = 60;

const map_height = 300;
const map_witdth = 300;
const start_move_speed = 1;

const cell_widht = 20;
const cell_height = 20;

const State = enum { new_game, in_game, score_screen };
const GameState = struct {
    game_state: State,

    map: [map_height][map_witdth]bool,
    head_pos: [2]usize,
    food_pos: [2]usize,
    snake_len: i64,
    snake_mov_per_second: i64,

    // scores: std.ArrayList(),

    fn init() GameState {
        return .{};
    }

    fn addFood() void {}

    // fn update(s: *GameState) void {
    //
    // }
    //
    // fn draw(s: * GameState) void {}
};

pub fn main() anyerror!void {
    const screenWidth = 1920;
    const screenHeight = 720;

    rl.initWindow(screenWidth, screenHeight, "raylib-zig [core] example - basic window");
    defer rl.closeWindow();

    rl.setTargetFPS(frame_rate);

    var x: i32 = screenWidth / 2;
    var y: i32 = screenHeight / 2;
    const speed: i32 = 5;

    while (!rl.windowShouldClose()) {
        if (rl.isKeyDown(.h)) {
            x -= speed * rl.getFrameTime();
        }
        if (rl.isKeyDown(.j)) {
            y += speed;
        }
        if (rl.isKeyDown(.k)) {
            y -= speed;
        }
        if (rl.isKeyDown(.l)) {
            x += speed;
        }

        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(.white);
        rl.drawRectangle(x, y, cell_height, cell_widht, .red);
        // rl.getFrameTime();
        rl.drawFPS(0, 0);
    }
}
