FROM ros:noetic-ros-base

# Evitar prompts interativos
ENV DEBIAN_FRONTEND=noninteractive

# Instalar dependências ROS e Gazebo
RUN apt-get update && apt-get install -y \
    ros-noetic-gazebo-ros \
    ros-noetic-gazebo-ros-pkgs \
    ros-noetic-gazebo-ros-control \
    ros-noetic-actionlib \
    ros-noetic-actionlib-msgs \
    git \
    python3-catkin-tools \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Criar workspace
RUN mkdir -p /ros1_ws/src
WORKDIR /ros1_ws/src

# Clonar pacote de simulação do TortoiseBot
COPY tortoisebot/ /ros1_ws/src/tortoisebot/

# Clonar seu pacote de waypoints do Checkpoint 23
RUN git clone https://github.com/Personal-Alejandro46/checkpoint_23_Unit_Testing_Task1.git

# Build do workspace
WORKDIR /ros1_ws
RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && catkin_make"

# Copiar script de teste
# COPY run_tests.sh /ros1_ws/run_tests.sh
# RUN chmod +x /ros1_ws/run_tests.sh