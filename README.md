# Add a LiDAR Sensor to Your Robot (ROS2 + Gazebo)

Take the differential-drive robot from the previous video and bolt a 360 degree LiDAR onto it. Watch the laser scan light up obstacles in RViz as the robot drives around an obstacle world.

This is a proper ROS2 ament_python package — build it with `colcon`, source the workspace, and launch.

## How it works
1. A new `lidar_link` cylinder is added on top of `base_link` in the URDF
2. A Gazebo `gpu_lidar` sensor is attached to that link, publishing on the `scan` topic at 10 Hz
3. A custom Gazebo world adds a ring of boxes and cylinders so the lidar has something to hit, plus the `gz-sim-sensors-system` plugin so the sensor actually fires
4. The launch file bridges the new `/scan` topic from Gazebo into ROS2 as a `sensor_msgs/LaserScan`
5. The RViz config visualises the live LaserScan together with the RobotModel and TF tree

## LiDAR specs (in URDF)
- 360 samples over a full 2π sweep
- 0.10 m to 10.0 m range
- 10 Hz update rate
- Small Gaussian noise

## Requirements
- Ubuntu 24.04 + ROS 2 Jazzy
- Gazebo (gz-sim, ships with `ros-jazzy-ros-gz`)
- The following ROS packages:
  ```bash
  sudo apt update
  sudo apt install -y \
      ros-jazzy-ros-gz \
      ros-jazzy-robot-state-publisher \
      ros-jazzy-rviz2 \
      ros-jazzy-teleop-twist-keyboard
  ```

## Build (colcon)

Clone the repo into the `src/` of a colcon workspace and build it:

```bash
# 1. Create a workspace
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws/src

# 2. Clone this repo
git clone https://github.com/Ahmed-m-abbas/ros2-lidar-sensor.git

# 3. Build the package
cd ~/ros2_ws
source /opt/ros/jazzy/setup.bash
colcon build --packages-select ros2_lidar_sensor --symlink-install

# 4. Source the workspace overlay
source ~/ros2_ws/install/setup.bash
```

`--symlink-install` means edits to launch/URDF/world files take effect without rebuilding.

## Run

You need three terminals. **Source the workspace in every terminal first**:

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash
```

**Terminal 1** — robot + Gazebo + bridge:
```bash
ros2 launch ros2_lidar_sensor robot_lidar.launch.py
```

**Terminal 2** — RViz with the lidar config:
```bash
rviz2 -d $(ros2 pkg prefix ros2_lidar_sensor)/share/ros2_lidar_sensor/config/robot.rviz
```

**Terminal 3** — drive the robot with the keyboard:
```bash
ros2 run teleop_twist_keyboard teleop_twist_keyboard
```

In RViz you should see:
- The robot model
- The TF tree
- A red point cloud from `/scan` outlining every obstacle around the robot

Drive with `i / j / k / l / ,` and watch the laser hits move in real time.

> If RViz shows nothing, set **Global Options → Fixed Frame** to `base_link`.

## Verify the topics

```bash
ros2 topic list
ros2 topic hz /scan         # should report ~10 Hz
ros2 topic echo /scan --once
```

## Project layout
```
ros2_lidar_sensor/
├── package.xml                       # ament_python manifest
├── setup.py                          # colcon build entry point
├── setup.cfg
├── resource/ros2_lidar_sensor        # ament resource marker
├── urdf/my_robot.urdf                # robot + lidar_link + gpu_lidar sensor
├── worlds/lidar_world.sdf            # custom world with obstacles + sensors plugin
├── launch/robot_lidar.launch.py      # robot_state_publisher + Gazebo + spawn + bridge
└── config/robot.rviz                 # RobotModel + TF + LaserScan view
```

## Tech
- ROS 2 Jazzy
- URDF
- Gazebo (gz-sim) + `gpu_lidar` sensor
- ros_gz_bridge
- RViz2

## License
MIT
