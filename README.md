# MoveIt 2 Tutorials via Pixi

This is a proof-of-concept for running the MoveIt 2 Tutorials in a completely isolated environment using **[pixi](https://pixi.sh)**. **Zero system-level ROS2 installation required.**

## 🚀 TL;DR Setup

0.  **Install pixi:**
```bash
curl -fsSL https://pixi.sh/install.sh | sh
```

1.  **Clone & Initialize:**

```bash
git clone https://github.com/XingxinHE/pixi_moveit2_tutorials
cd pixi_moveit2_tutorials
```

2.  **Clone MoveIt 2 Repos:**
```bash
pixi run clone
pixi run import
```

3.  **Build (Includes Auto-Patching):**

```bash
pixi run build
```

4.  **Launch Demo:**

```bash
pixi run ros2 launch moveit2_tutorials demo.launch.py rviz_config:=panda_moveit_config_demo_empty.rviz
```

5.  **Rviz:**

Click the `Add` button on the bottom left and select `MotionPlanning`. Then you should see:

<img src="./assets/rviz.png" width=30%>