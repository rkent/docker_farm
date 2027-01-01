#!/bin/bash
export ROS_DISTRO=${ROS_DISTRO:-'rolling'}
export ROS_VERSION=2
export ROS_PYTHON_VERSION=3
python3 -m venv --system-site-packages venv
source venv/bin/activate
if [ "${SOURCE_ROS:-true}" = "true" ]; then
    echo "Sourcing /opt/ros/${ROS_DISTRO}/setup.bash"
    source "/opt/ros/${ROS_DISTRO}/setup.bash"
else
    echo "Not sourcing the ROS environment"
fi
# python3 -m pip install osrf-pycommon
python3 -m pip install ./rosdoc2
echo "Execute rosdoc2 $1"
rosdoc2 $1
