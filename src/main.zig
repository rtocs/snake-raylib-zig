const rl = @import("raylib");
const std = @import("std");

const State = enum { new_game, in_game, score_screen };
const GameState = struct {
    game_state: State,
    x_max: i64,
    y_max: i64,

    map: [][]bool,

    //
    move_speed: i64,

    curr_lenght: i64,
    scores: std.ArrayList(i64),

    fn init() GameState {
        return .{};
    }

    fn update(s: *GameState) void {}
};

pub fn main() anyerror!void {
    const screenWidth = 1920;
    const screenHeight = 720;

    rl.initWindow(screenWidth, screenHeight, "raylib-zig [core] example - basic window");
    defer rl.closeWindow(); // Close window and OpenGL context

    rl.setTargetFPS(60);

    var x: i32 = screenWidth / 2;
    var y: i32 = screenHeight / 2;
    const speed: i32 = 5;

    while (!rl.windowShouldClose()) {
        if (rl.isKeyDown(.h)) {
            x -= speed;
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
        rl.drawCircle(x, y, 20, .red);
    }
}
