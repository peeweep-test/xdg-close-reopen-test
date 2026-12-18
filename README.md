# xdg-close-reopen-test

最小 Qt Quick 客户端，用来验证合成器在窗口反复 close/reopen 时的 `xdg_toplevel` 行为。

窗口每次打开都以**最大化状态** map（`visibility: Window.Maximized`），因此合成器从头到尾
没有保存过它的 normal geometry —— 正是 `beginMoveResizeForSeat()` 里 de-tile 分支需要处理的
"一打开就最大化"路径。

交互：

- 点窗口里的按钮关闭窗口；
- 关闭后由 `Timer` 在 2 秒后自动重新打开一个新的最大化窗口。

## 构建与运行

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build

# 在 Wayland 会话里运行（会自动连到当前 WAYLAND_DISPLAY）
./build/xdg-close-reopen-test

# 无会话时冒烟测试
QT_QPA_PLATFORM=offscreen ./build/xdg-close-reopen-test
```

## 关键点

- `main.cpp` 设置 `setQuitOnLastWindowClosed(false)`：窗口关闭后应用必须存活到定时器重新开窗。
- `Main.qml` 的 `onClosing` 里用 `Qt.callLater(win.destroy)` 销毁旧窗口，而不是在 `onClosing`
  内部直接 `destroy()`，避免关闭流程被中断。
- 每次重开的窗口都是新对象，会把 `visibility` 重新设成 `Window.Maximized`，重新走一遍
  "map 即最大化、无 restore 几何"的路径。
