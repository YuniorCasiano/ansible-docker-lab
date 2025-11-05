# Práctica de Ansible con Docker

## Descripción

Esta práctica automatiza la configuración de servidores web Nginx usando Ansible. Los servidores son simulados con contenedores Docker para facilitar el aprendizaje.

## ¿Qué hace esta práctica?

- Crea 2 servidores simulados con Docker (node1 y node2)
- Usa Ansible para instalar y configurar Nginx automáticamente
- Despliega una página web personalizada en ambos servidores

## Requisitos

- Docker y Docker Compose
- Ansible

## Archivos del proyecto

- `Dockerfile` - Imagen Ubuntu con SSH configurado
- `docker-compose.yml` - Define los 2 servidores
- `inventory.ini` - Lista de servidores para Ansible
- `ansible.cfg` - Configuración de Ansible
- `playbook.yml` - Tareas de automatización
- `site/index.html` - Página web a desplegar

## Cómo ejecutar

1. Levantar los contenedores:
```bash
docker compose up --build -d
```

2. Verificar conexión con Ansible:
```bash
ansible all -m ping
```

3. Ejecutar el playbook:
```bash
ansible-playbook playbook.yml
```

4. Ver el resultado en el navegador:
- http://localhost:2222
- http://localhost:2223

## Detener los contenedores
```bash
docker compose down
```

## Resultado

Al finalizar, tendrás 2 servidores web Nginx funcionando con una página personalizada, todo configurado automáticamente con Ansible.