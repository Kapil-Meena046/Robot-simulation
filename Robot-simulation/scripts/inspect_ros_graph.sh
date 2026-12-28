#!/usr/bin/env bash
set -euo pipefail

echo "=== ROS 2 distribution ==="
echo "${ROS_DISTRO:-Not set}"

echo
echo "=== ROS 2 nodes ==="
ros2 node list

echo
echo "=== ROS 2 topics ==="
ros2 topic list

echo
echo "=== Key topic types ==="
for topic in /cmd_vel /odom /scan /joint_states /image_raw /camera_info; do
  if ros2 topic list | grep -Fxq "$topic"; then
    printf "%s: " "$topic"
    ros2 topic type "$topic"
  else
    echo "$topic: not currently available"
  fi
done

echo
echo "Source /opt/ros/jazzy/setup.bash and your workspace setup.bash first."
