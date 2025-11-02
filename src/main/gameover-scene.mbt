pub struct GameOverScene {
  mut next_scene : UInt
  mut score : UInt
}

pub fn GameOverScene::new() -> GameOverScene {
  { next_scene: 0, score: 0 }
}

pub fn update(self : GameOverScene) -> UInt {
  @wasm4.set_draw_colors(1, index=2)
  @wasm4.set_draw_colors(2, index=1)
  let score = self.score.to_string()
  @wasm4.text("GameOver!", (160 - 72) / 2, 60)
  @wasm4.text("Your score: " + score, (160 - (12 + score.length()) * 8) / 2, 70)
  @wasm4.text("Press x to restart!", 4, 80)
  self.input()
  if self.next_scene == 1 {
    return 1
  }
  return 2
}

pub fn input(self : GameOverScene) -> Unit {
  let gamepad = @wasm4.get_gamepad()
  if gamepad.button_1 {
    self.next_scene = 1
  }
}
