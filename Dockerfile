FROM ubuntu:24.04

# Instalar SSH, Python, sudo y nginx
RUN apt update && apt install -y openssh-server python3 sudo nginx

# Crear usuario ansible con contraseña
RUN useradd -ms /bin/bash ansible && \
    echo 'ansible:ansible' | chpasswd

# Dar permisos de sudo SIN contraseña al usuario ansible
RUN echo 'ansible ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Configurar SSH
RUN mkdir /var/run/sshd

# Permitir login con contraseña (para pruebas)
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Crear script de inicio para SSH y Nginx
RUN echo '#!/bin/bash\nservice nginx start\n/usr/sbin/sshd -D' > /start.sh && chmod +x /start.sh

EXPOSE 22 80

CMD ["/start.sh"]