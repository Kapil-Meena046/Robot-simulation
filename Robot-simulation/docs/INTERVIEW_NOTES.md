# Interview Notes

## 60-second project explanation
I worked on a ROS 2 mobile robot simulation using ROS 2 Jazzy, Gazebo Harmonic, and RViz2. I configured the development workspace, launched a differential-drive robot simulation, tested velocity commands through `/cmd_vel`, and inspected simulated LiDAR, camera, odometry, and joint-state topics through the ROS–Gazebo bridge. I also adjusted a launch configuration to avoid resolving an optional Nav2 dependency when Nav2 was disabled. The project helped me understand robot simulation, ROS 2 communication, sensor data flow, and systematic debugging.

## Challenging issue
One issue I investigated was sensor data not updating while Gazebo was running. I checked ROS 2 topics and bridge communication, then noticed that the simulation was paused. After resuming Gazebo, simulation-driven messages started updating. This taught me to check simulation state and message flow before changing configuration.

## Key concepts
- ROS 2: robotics middleware.
- Node: executable process performing a robotics function.
- Topic: named message channel using publisher/subscriber communication.
- Service: request-response communication.
- Action: long-running task interface with feedback and cancellation.
- Gazebo: robot and environment simulation.
- RViz2: ROS data visualization.
- `ros_gz_bridge`: connects selected ROS 2 and Gazebo Transport topics.
- URDF: XML robot description format.
- Link: rigid robot component.
- Joint: connection defining relative movement between links.
- TF2: coordinate-frame transformation library.
- Odometry: estimate of robot motion and pose.

## Scope accuracy
Describe configuration, integration, testing, and debugging work actually performed. Do not claim independent robot design, original drive-controller development, physical sensor drivers, custom odometry, SLAM/Nav2, or physical robot testing.
