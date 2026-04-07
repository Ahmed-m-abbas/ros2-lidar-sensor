#!/bin/bash
# Launch the robot + lidar in Gazebo with the obstacle world
source /opt/ros/jazzy/setup.bash
ros2 launch $(dirname "$0")/launch/robot_lidar.launch.py
