FROM ubuntu:22.04

# Actualizar e instalar dependencias necesarias (SSH y sudo)
RUN apt-get update && apt-get install -y openssh-server sudo python3

# Configurar el servicio SSH
RUN mkdir /var/run/sshd

# Crear usuario ansible con clave ansible y bash como consola por defecto
RUN useradd -m -s /bin/bash ansible && echo "ansible:ansible" | chpasswd

# Dar privilegios sudo sin password al usuario ansible
RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Exponer puerto 22 para SSH
EXPOSE 22

# Iniciar SSH
CMD ["/usr/sbin/sshd", "-D"]