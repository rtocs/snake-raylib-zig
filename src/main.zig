const rl = @import("raylib");
const std = @import("std");

const screen_width = 800;
const screen_height = 600;
const cell_size = 20;
const cols = screen_width / cell_size;
const rows = screen_height / cell_size;
const max_snake = (cols * rows);
const frame_rate = 60;
const move_interval: f64 = 0.1;

const Dir = enum { up, down, left, right };
const Point = struct { x: i32, y: i32 };

var snake: [max_snake]Point = undefined;
var snake_len: usize = 0;
var dir: Dir = .right;
var food: Point = undefined;

fn spawnFood() void {
    var rng = std.Random.DefaultPrng.init(0);
    while (true) {
        const p = Point{ .x = rng.random().intRangeAtMost(i32, 0, cols - 1), .y = rng.random().intRangeAtMost(i32, 0, rows - 1) };
        var on_snake = false;
        var i: usize = 0;
        while (i < snake_len) : (i += 1) {
            if (snake[i].x == p.x and snake[i].y == p.y) {
                on_snake = true;
                break;
            }
        }
        if (!on_snake) {
            food = p;
            return;
        }
    }
}

fn resetGame() void {
    snake[0] = Point{ .x = 5, .y = 5 };
    snake_len = 1;
    dir = .right;
    spawnFood();
}

pub fn main() anyerror!void {
    rl.initWindow(screen_width, screen_height, "Snake");
    defer rl.closeWindow();
    rl.setTargetFPS(frame_rate);

    resetGame();

    var accumulator: f64 = 0.0;
    var last_time: f64 = rl.getTime();

    while (!rl.windowShouldClose()) {
        const current_time: f64 = rl.getTime();
        const frame_time: f64 = current_time - last_time;
        last_time = current_time;
        accumulator += frame_time;

        if (rl.isKeyPressed(.up) and dir != .down) dir = .up;
        if (rl.isKeyPressed(.down) and dir != .up) dir = .down;
        if (rl.isKeyPressed(.left) and dir != .right) dir = .left;
        if (rl.isKeyPressed(.right) and dir != .left) dir = .right;

        // Update snake position based on time
        while (accumulator >= move_interval) {
            accumulator -= move_interval;

            const head = snake[0];
            var new_head = head;
            switch (dir) {
                .up => new_head.y -= 1,
                .down => new_head.y += 1,
                .left => new_head.x -= 1,
                .right => new_head.x += 1,
            }

            var dead = false;
            if (new_head.x < 0 or new_head.x >= cols or new_head.y < 0 or new_head.y >= rows) dead = true;
            var i: usize = 0;
            while (i < snake_len) : (i += 1) {
                if (snake[i].x == new_head.x and snake[i].y == new_head.y) dead = true;
            }

            if (dead) {
                resetGame();
                // Reset accumulator after game over to prevent immediate moves
                accumulator = 0.0;
                continue;
            }

            var j: usize = snake_len;
            while (j > 0) : (j -= 1) {
                snake[j] = snake[j - 1];
            }
            snake[0] = new_head;

            if (new_head.x == food.x and new_head.y == food.y) {
                snake_len += 1;
                spawnFood();
            }
        }

        rl.beginDrawing();
        defer rl.endDrawing();
        rl.clearBackground(.black);

        var k: usize = 0;
        while (k < snake_len) : (k += 1) {
            rl.drawRectangle(snake[k].x * cell_size, snake[k].y * cell_size, cell_size - 1, cell_size - 1, .green);
        }
        rl.drawRectangle(food.x * cell_size, food.y * cell_size, cell_size - 1, cell_size - 1, .red);

        var buf: [32:0]u8 = undefined;
        const score_text = try std.fmt.bufPrintZ(&buf, "Score: {d}", .{snake_len});
        rl.drawText(score_text, 10, 10, 20, .white);
    }
}
