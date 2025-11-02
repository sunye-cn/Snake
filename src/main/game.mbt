pub struct Game {
  mut game_scene : GameScene
  mut gameover_scene : GameOverScene
  mut prev_scene : UInt // 1. GameScene 2. GameOverScene 
  mut cur_scene : UInt
}

pub fn Game::new() -> Game {
  {
    game_scene: GameScene::new(),
    gameover_scene: GameOverScene::new(),
    prev_scene: 1,
    cur_scene: 1,
  }
}

pub fn update(self : Game) -> Unit {
  if self.cur_scene != self.prev_scene {
    if self.cur_scene == 1 {
      self.game_scene = GameScene::new()
    } else if self.cur_scene == 2 {
      self.gameover_scene = GameOverScene::new()
      self.gameover_scene.score = self.game_scene.score
    }
  }
  let mut next = self.cur_scene
  if self.cur_scene == 1 {
    next = self.game_scene.update()
  } else if self.cur_scene == 2 {
    next = self.gameover_scene.update()
  }
  self.prev_scene = self.cur_scene
  self.cur_scene = next
}
