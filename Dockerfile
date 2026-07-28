# Usamos una imagen base oficial de Node.js ligera
FROM node:20-alpine

# Definimos el directorio de trabajo en el contenedor
WORKDIR /usr/src/app

# Copiamos los archivos de definición de dependencias
COPY package*.json ./

# Instalamos las dependencias
RUN npm install --only=production

# Copiamos el resto de los archivos del proyecto
COPY . .

# Exponemos el puerto que utiliza el servidor Express
EXPOSE 3000

# Variable de entorno para indicar que estamos en Docker
ENV IS_DOCKER=true

# Comando para arrancar la aplicación
CMD [ "npm", "start" ]
