# 1. Usar una imagen oficial de Python como base
FROM python:3.9-slim

# 2. Establecer el directorio de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiar los archivos de tu computadora al contenedor
COPY . /app

# 4. Instalar las dependencias necesarias
RUN pip install --no-cache-dir -r requirements.txt

# 5. Exponer el puerto que usa la aplicación
EXPOSE 5000

# 6. Comando para iniciar la aplicación
CMD ["python", "app.py"]