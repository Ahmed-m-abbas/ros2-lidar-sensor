#!/bin/bash
# Open RViz with the lidar config (RobotModel + TF + LaserScan)
source /opt/ros/jazzy/setup.bash
rviz2 -d $(dirname "$0")/config/robot.rviz
