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
COPY checkpoint_23_Unit_Testing_Task1/tortoisebot_waypoints/ /ros1_ws/src/tortoisebot_waypoints/

COPY ros1_ci/start_simulation.sh /ros1_ws/start_simulation.sh
RUN chmod +x /ros1_ws/start_simulation.sh

# Build do workspace
WORKDIR /ros1_ws
RUN /bin/bash -c "source /opt/ros/noetic/setup.bash && catkin_make"
RUN sed -i 's|source "/opt/ros/$ROS_DISTRO/setup.bash"|source "/ros1_ws/devel/setup.bash"|g' /ros_entrypoint.sh


#CMD ["bash"]
CMD ["/ros1_ws/start_simulation.sh"]