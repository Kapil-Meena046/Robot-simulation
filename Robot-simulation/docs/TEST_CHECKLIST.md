# Test Checklist

Record date, environment, result, and notes when repeating tests.

## Environment
- [ ] Ubuntu 24.04 starts.
- [ ] ROS 2 Jazzy setup script can be sourced.
- [ ] Workspace setup script can be sourced.
- [ ] Required packages are discoverable.

## Build and launch
- [ ] `colcon build --symlink-install --packages-select andino_gz` completes.
- [ ] `ros2 launch andino_gz andino_gz.launch.py --show-args` works.
- [ ] Gazebo Harmonic starts.
- [ ] Robot appears in simulation.

## Control
- [ ] `/cmd_vel` exists with type `geometry_msgs/msg/Twist`.
- [ ] Forward command moves the robot.
- [ ] Angular command rotates the robot.
- [ ] Zero-velocity command stops the robot.

## Feedback and sensors
- [ ] `/odom` publishes `nav_msgs/msg/Odometry`.
- [ ] `/scan` publishes `sensor_msgs/msg/LaserScan`.
- [ ] `/joint_states` publishes `sensor_msgs/msg/JointState`.
- [ ] `/image_raw` publishes `sensor_msgs/msg/Image` when camera simulation is active.
- [ ] `/camera_info` publishes `sensor_msgs/msg/CameraInfo` when camera simulation is active.

## Visualization and evidence
- [ ] RViz2 starts with project configuration.
- [ ] Fixed Frame is valid.
- [ ] RobotModel display is available.
- [ ] TF frames are visible.
- [ ] Add genuine Gazebo, RViz2, terminal-topic, and teleoperation screenshots.
