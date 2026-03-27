FROM ubuntu:20.04

RUN apt update && apt install -y openssh-server sudo

RUN mkdir /var/run/sshd

# Crear usuario ansible
RUN useradd -m ansible && echo "ansible:ansible" | chpasswd

# Dar permisos sudo sin password
RUN usermod -aG sudo ansible
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Permitir login por password
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
