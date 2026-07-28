# DevOps Hola Mundo 🚀

Una aplicación web moderna y premium desarrollada en Node.js y Express para demostrar las capacidades del ciclo de vida DevOps, integración continua (CI) y despliegue continuo (CD).

## 🛠 Tecnologías Utilizadas

- **Servidor:** Node.js, Express.js
- **Contenedorización:** Docker, Dockerfile optimizado con imágenes ligeras Alpine.
- **CI/CD:** GitHub Actions (Integración y Entrega Continua).
- **Despliegue:** Render.com (o proveedor equivalente de hosting en la nube).

## 📦 Estructura del Workflow de CI/CD

El workflow automático definido en `.github/workflows/deploy.yml` realiza los siguientes pasos en cada push a la rama `main`:

1. **Checkout:** Descarga el código del repositorio.
2. **Setup Variables:** Obtiene el SHA corto del commit y la fecha actual para etiquetar la versión.
3. **Docker Login:** Autenticación segura en Docker Hub utilizando un Access Token de API.
4. **Docker Build:** Compila la imagen de Docker utilizando las etiquetas `latest`, `SHA_SHORT`, y `DATE`.
5. **Docker Push:** Sube las imágenes etiquetadas a Docker Hub.
6. **Render Deploy:** Lanza el despliegue automático del servicio en Render mediante su API de deploys.

## 🚀 Despliegue Local con Docker

Puedes ejecutar esta aplicación localmente utilizando Docker con los siguientes comandos:

```bash
# Construir la imagen localmente
docker build -t devops-hola-mundo .

# Iniciar el contenedor en el puerto 3000
docker run -p 3000:3000 devops-hola-mundo
```

Una vez iniciado, la aplicación estará disponible en [http://localhost:3000](http://localhost:3000).

## 🔐 Configuración de Secrets en GitHub

Para que la automatización funcione correctamente, debes configurar los siguientes secrets en tu repositorio de GitHub (**Settings > Secrets and variables > Actions**):

- `DOCKER_USERNAME`: Tu usuario de Docker Hub.
- `DOCKER_PASSWORD`: Tu Access Token de Docker Hub.
- `RENDER_API_KEY`: Tu API Key de Render.com.
- `RENDER_SERVICE_ID`: El ID de tu servicio web en Render.
