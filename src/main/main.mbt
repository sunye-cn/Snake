pub fn start() -> Unit {
  @wasm4.set_palette(1, @wasm4.rgb(0xfef6d5)) // 黄色
  @wasm4.set_palette(2, @wasm4.rgb(0xa11818)) // 红色
  @wasm4.set_palette(3, @wasm4.rgb(0xa5cdaa)) // 叶绿
  @wasm4.set_palette(4, @wasm4.rgb(0x638f34)) // 深绿
}

let game : Game = Game::new()

pub fn upd() -> Unit {
  game.update()
}
