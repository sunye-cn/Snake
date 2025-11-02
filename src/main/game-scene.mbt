let random : @random.Rand = @random.new()

let fruit : @wasm4.Sprite = @wasm4.sprite(
  b"\x00\xa0\x02\x00\x0e\xf0\x36\x5c\xd6\x57\xd5\x57\x35\x5c\x0f\xf0",
)

pub struct GameScene {
  snake : Snake
  mut frame_count : UInt
  mut prev_gamepad : @wasm4.GamePad
  mut fruit : Point
  mut score : UInt
}

pub fn GameScene::new() -> GameScene {
  {
    snake: Snake::new(),
    frame_count: 0,
    prev_gamepad: @wasm4.GamePad::default(),
    fruit: Point::{ x: random.int() % 20, y: random.int() % 19 },
    score: 0,
  }
}

pub fn update(self : GameScene) -> UInt {
  self.frame_count += 1
  self.input()
  if self.snake.is_dead() {
    return 2
  }
  if self.frame_count % 15 == 0 {
    let dropped_pos = self.snake.update()
    if self.snake.body.front() == Some(self.fruit) {
      match dropped_pos {
        Some(pos) => self.snake.body.push_back(pos)
        None => ()
      }
      self.fruit = Point::{
        x: random.int().abs() % 20,
        y: random.int().abs() % 19,
      }
      self.score += 10
    }
  }
  self.snake.draw()
  @wasm4.set_draw_colors(0, index=1)
  @wasm4.set_draw_colors(2, index=2)
  @wasm4.set_draw_colors(3, index=3)
  @wasm4.set_draw_colors(4, index=4)
  fruit.blit(
    self.fruit.x * 8,
    self.fruit.y * 8,
    8,
    8,
    { one_bit_per_pixel: false, flip_x: false, flip_y: false, rotate: false },
  )
  @wasm4.set_draw_colors(4, index=1) // blue, background
  @wasm4.set_draw_colors(4, index=2)
  @wasm4.rect(0, 151, 160, 8)
  @wasm4.set_draw_colors(4, index=2)
  @wasm4.set_draw_colors(1, index=1)
  @wasm4.text("Score:" + self.score.to_string(), 0, 151)
  let next_scene : UInt = 1
  return next_scene
}

pub fn input(self : GameScene) -> Unit {
  let gamepad = @wasm4.get_gamepad()
  if gamepad != self.prev_gamepad {
    if gamepad.button_down {
      self.snake.down()
    }
    if gamepad.button_left {
      self.snake.left()
    }
    if gamepad.button_right {
      self.snake.right()
    }
    if gamepad.button_up {
      self.snake.up()
    }
  }
  self.prev_gamepad = gamepad
}
