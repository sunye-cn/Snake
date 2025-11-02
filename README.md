# 🐍 经典贪吃蛇

一个使用 MoonBit 语言和 WASM-4 游戏引擎开发的经典贪吃蛇游戏。

## ✨ 特性

- 🎮 流畅的游戏体验
- 🎨 复古像素风格
- 🏆 实时分数统计
- 💀 碰撞检测系统
- 🔄 游戏场景切换

## 🎯 游戏玩法

使用方向键控制贪吃蛇移动:
- `↑` 向上移动
- `↓` 向下移动
- `←` 向左移动
- `→` 向右移动

**游戏规则:**
- 吃到水果得 10 分
- 撞到自己或边界游戏结束
- 按 `X` 键重新开始

## 🚀 快速开始

### 前置要求

- [MoonBit](https://www.moonbitlang.com/) 工具链
- [WASM-4](https://wasm4.org/) 运行环境

### 构建项目

```bash
moon build --target wasm-gc
```

### 运行游戏

```bash
w4 run target/wasm-gc/release/build/main/main.wasm
```

## 📁 项目结构

```
src/main/
├── main.mbt          # 游戏入口和初始化
├── game.mbt          # 游戏场景管理器
├── game-scene.mbt    # 游戏主场景
├── gameover-scene.mbt # 游戏结束场景
└── snake.mbt         # 蛇的逻辑实现
```

## 🎨 技术亮点

- **场景管理**: 实现了游戏场景和结束场景的流畅切换
- **状态机设计**: 使用 [`Game`](src/main/game.mbt) 结构体管理场景状态
- **碰撞检测**: 在 [`Snake::is_dead`](src/main/snake.mbt) 中实现精确的碰撞判定
- **随机生成**: 使用 `@random.Rand` 生成随机水果位置

## 🎮 核心实现

### 蛇的移动
[`Snake::update`](src/main/snake.mbt) 实现了蛇的移动逻辑,通过双端队列高效管理蛇身。

### 游戏循环
[`GameScene::update`](src/main/game-scene.mbt) 每 15 帧更新一次蛇的位置,保证游戏速度适中。

### 输入处理
通过 [`@wasm4.get_gamepad()`](.mooncakes/moonbitlang/wasm4/memory.mbt) 获取玩家输入,支持防止反向移动。

## 📊 游戏数据

- 游戏区域: 20×19 格子 (160×152 像素)
- 蛇初始长度: 3 节
- 移动速度: 15 帧/步
- 单个水果分数: 10 分

## 🛠️ 技术栈

- **语言**: [MoonBit](https://www.moonbitlang.com/)
- **游戏引擎**: [WASM-4](https://wasm4.org/)
- **依赖管理**: MoonBit Package Manager
- **构建目标**: WebAssembly (wasm-gc)

## 📄 开源协议

本项目基于 [Apache-2.0](LICENSE) 协议开源。

## 🤝 贡献

欢迎提交 Issue 和 Pull Request!

## 🎓 学习资源

- [MoonBit 官方文档](https://www.moonbitlang.com/docs/)
- [WASM-4 开发指南](https://wasm4.org/docs/)

---

⭐ 如果这个项目对你有帮助,请给个 Star!