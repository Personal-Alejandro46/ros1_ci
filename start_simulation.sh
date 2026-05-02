#!/bin/bash
source /ros1_ws/devel/setup.bash

# 1. Iniciar simulação Gazebo
roslaunch tortoisebot_gazebo tortoisebot_playground.launch \
    headless:=true gui:=false &
GAZEBO_PID=$!

# Aguardar Gazebo iniciar
sleep 15

# 2. Iniciar Action Server
rosrun tortoisebot_waypoints waypoints_server.py &
SERVER_PID=$!

echo "Simulation e Action Server started !"
echo "GAZEBO_PID: $GAZEBO_PID"
echo "SERVER_PID: $SERVER_PID"

# Manter container rodando
wait