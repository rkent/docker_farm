#!/bin/bash
export ROS_DISTRO=${ROS_DISTRO:-'rolling'}
export ROS_VERSION=2
python3 -m venv --system-site-packages venv
source venv/bin/activate
source /opt/ros/${ROS_DISTRO}/setup.bash
sudo apt-get update
rosdep update
# Each repo is a separate path: rosdep fails on duplicate package names within one path.
rosdep install --from-paths $REPOS/$ROS_DISTRO/* --ignore-src -y -r -t doc
# python3 -m pip install osrf-pycommon
python3 -m pip install ./rosdoc2
echo "Execute rosdoc2 $1"
rosdoc2 $1
