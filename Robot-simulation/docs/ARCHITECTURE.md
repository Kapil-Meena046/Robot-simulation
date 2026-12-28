# System Architecture

```text
User / Teleoperation
        |
        v
  ROS 2 /cmd_vel
        |
        v
 ROS–Gazebo Bridge
        |
        v
Gazebo Drive System
        |
        v
Andino Simulation
        |
        +---- Simulated LiDAR
        +---- Simulated Camera
        +---- Odometry / Joint State
                    |
                    v
             Gazebo Transport
                    |
                    v
             ROS–Gazebo Bridge
                    |
          +---------+---------+
          |         |         |
        /scan    /image_raw  /odom
          |         |         |
          +---------+---------+
                    |
                    v
                  RViz2
```

## Command path
`/cmd_vel` -> bridge -> Gazebo drive system -> simulated robot motion.

## Feedback path
Gazebo simulation -> bridge -> ROS 2 topics -> ROS 2 tools and RViz2.

## Topic mappings

| Topic | Type | Direction in this setup |
|---|---|---|
| `/cmd_vel` | `geometry_msgs/msg/Twist` | ROS 2 to Gazebo |
| `/odom` | `nav_msgs/msg/Odometry` | Gazebo to ROS 2 |
| `/scan` | `sensor_msgs/msg/LaserScan` | Gazebo to ROS 2 |
| `/scan/points` | `sensor_msgs/msg/PointCloud2` | Gazebo to ROS 2 |
| `/joint_states` | `sensor_msgs/msg/JointState` | Gazebo to ROS 2 |
| `/image_raw` | `sensor_msgs/msg/Image` | Gazebo to ROS 2 |
| `/camera_info` | `sensor_msgs/msg/CameraInfo` | Gazebo to ROS 2 |

Exact availability depends on launch configuration and active simulation systems.

## Debugging boundaries
Check topic existence and type, active publishers, bridge process, Gazebo-side topic, simulation play state, and the relevant drive or sensor system.
