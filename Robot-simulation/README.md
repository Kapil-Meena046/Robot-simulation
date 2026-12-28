# ROS 2 Mobile Robot Simulation

A ROS 2 Jazzy and Gazebo Harmonic mobile robot simulation project, documenting environment setup, robot simulation, teleoperation, ROS–Gazebo communication, sensor topics, RViz2 visualization, and troubleshooting.

## Stack
- Ubuntu 24.04 ARM64
- ROS 2 Jazzy
- Gazebo Harmonic
- RViz2
- `ros_gz_bridge`
- `colcon`

## Project workflow
1. Build and source the ROS 2 workspace.
2. Launch the robot simulation in Gazebo.
3. Bridge selected Gazebo Transport topics to ROS 2.
4. Send velocity commands through `/cmd_vel`.
5. Inspect `/odom`, `/scan`, `/joint_states`, and camera topics.
6. Visualize robot information in RViz2.

## Important topics

| Topic | Message type | Purpose |
|---|---|---|
| `/cmd_vel` | `geometry_msgs/msg/Twist` | Velocity commands |
| `/odom` | `nav_msgs/msg/Odometry` | Robot odometry |
| `/scan` | `sensor_msgs/msg/LaserScan` | LiDAR measurements |
| `/scan/points` | `sensor_msgs/msg/PointCloud2` | Point-cloud data |
| `/joint_states` | `sensor_msgs/msg/JointState` | Joint state information |
| `/image_raw` | `sensor_msgs/msg/Image` | Camera image data |
| `/camera_info` | `sensor_msgs/msg/CameraInfo` | Camera calibration information |

## Workspace
```text
andino_ws/
├── src/
│   ├── andino_description/
│   ├── andino_slam/
│   └── andino_gz/
├── build/
├── install/
└── log/
```

## Launch
```bash
source /opt/ros/jazzy/setup.bash
source ~/robotics_learning/andino_ws/install/setup.bash
ros2 launch andino_gz andino_gz.launch.py nav2:=False rviz:=False
```

Launch RViz2 separately:
```bash
source /opt/ros/jazzy/setup.bash
source ~/robotics_learning/andino_ws/install/setup.bash
ros2 run rviz2 rviz2 -d ~/robotics_learning/andino_ws/src/andino_gz/rviz/andino_gz.rviz
```

## Example commands
Forward:
```bash
ros2 topic pub --once /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.10}, angular: {z: 0.0}}"
```
Rotate:
```bash
ros2 topic pub --once /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.0}, angular: {z: 0.20}}"
```
Stop:
```bash
ros2 topic pub --once /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.0}, angular: {z: 0.0}}"
```

## Repository contents
- `docs/PROJECT_OVERVIEW.md` — project objective, architecture, workflow, scope
- `docs/ARCHITECTURE.md` — system and topic communication
- `docs/DEVELOPMENT_LOG.md` — milestones and debugging
- `docs/INTERVIEW_NOTES.md` — project interview revision
- `docs/TEST_CHECKLIST.md` — verification checklist
- `scripts/inspect_ros_graph.sh` — ROS graph inspection helper
- `screenshots/` — add genuine screenshots from your simulation
- `diagrams/` — add project-specific diagrams

## Evidence
Add your own screenshots: `gazebo_robot.png`, `rviz_robot.png`, `lidar_visualization.png`, `ros2_topics.png`, and `robot_teleoperation.png`. Do not use stock or generated images as proof of execution.

## Scope and limitations
This repository documents simulation setup, integration, testing, and debugging. It does not claim independent development of the Andino robot design, original drive controller, physical sensor drivers, custom odometry, SLAM, Nav2, or physical robot integration.

## Acknowledgements
The robot platform and simulation packages are based on:
- https://github.com/Ekumen-OS/andino
- https://github.com/Ekumen-OS/andino_gz
- https://github.com/nurbsmachine/robotics_essentials_ros2-course

Retain upstream attribution and license requirements when distributing upstream source code.
