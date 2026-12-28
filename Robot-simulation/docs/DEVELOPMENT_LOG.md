# Development Log

## Environment and workspace
- Set up Ubuntu 24.04 ARM64 in UTM on Apple Silicon.
- Installed and used ROS 2 Jazzy.
- Set up `andino_ws` and built selected packages with colcon.

## Simulation
- Configured and launched the Andino differential-drive simulation in Gazebo Harmonic.
- Used the ROS–Gazebo bridge configuration to expose selected topics to ROS 2.
- Opened RViz2 to inspect robot model, TF frames, and available sensor/state displays.

## Launch configuration issue
**Symptom:** Gazebo launch failed because the launch file attempted to resolve `nav2_bringup` even when Nav2 was disabled.

**Cause:** Nav2 package resolution was performed unconditionally.

**Change:** Adjusted the workspace launch file so Nav2 package resolution occurs only when Nav2 is enabled.

**Verification:** Python compilation, selected-package colcon build, launch argument inspection, and an actual simulation launch succeeded.

## Simulation-time issue
**Symptom:** Simulation-driven sensor/state messages stopped updating while Gazebo was paused.

**Diagnosis and resolution:** The simulation clock was not advancing. Resumed Gazebo and checked topic messages again.

## Communication checks
- Inspected ROS 2 topic names and message types.
- Tested movement through `/cmd_vel`.
- Inspected `/odom`, `/scan`, `/joint_states`, `/image_raw`, and `/camera_info`.
- Checked Gazebo topic availability.

## Known limitations
No custom sensor drivers, custom odometry, SLAM, Nav2, or physical robot testing is claimed.
