# Project Overview

## Objective
Configure and operate a differential-drive mobile robot simulation with ROS 2 Jazzy and Gazebo Harmonic. Test robot control, simulated sensor communication, odometry, and visualization.

## Environment
- Host: Apple Silicon Mac
- Virtualization: UTM
- Guest OS: Ubuntu 24.04 ARM64
- Middleware: ROS 2 Jazzy
- Simulator: Gazebo Harmonic
- Visualization: RViz2

## Main components
- **ROS 2 workspace:** organizes robot description, Gazebo integration, and SLAM-related packages.
- **Gazebo:** simulates the world, physics, robot motion, and sensors.
- **ROS–Gazebo bridge:** connects selected Gazebo Transport topics with ROS 2 topics.
- **RViz2:** visualizes robot description, coordinate frames, and available sensor/state data.

## Execution flow
1. Source ROS 2 and the workspace.
2. Launch Gazebo and spawn the robot.
3. Start the configured bridge.
4. Publish velocity commands on `/cmd_vel`.
5. Inspect `/odom`, `/scan`, `/joint_states`, and camera topics.
6. Open RViz2 and inspect robot and sensor information.

## Important workspace files
| File | Role |
|---|---|
| `andino_gz/launch/andino_gz.launch.py` | Coordinates simulation startup and launch arguments |
| `andino_gz/config/bridge_config.yaml` | Configures selected ROS–Gazebo topic mappings |
| `andino_gz/rviz/andino_gz.rviz` | RViz2 display configuration |

## Work performed
Environment and workspace setup, simulation launch and configuration, launch-file adjustment for optional Nav2 resolution, teleoperation testing, topic inspection, and RViz2 visualization.

## Current limitations
No custom ROS 2 publisher/subscriber nodes, physical sensor drivers, custom odometry algorithm, SLAM, Nav2 autonomous navigation, or physical robot integration have been completed.
