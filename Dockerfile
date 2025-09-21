#Imagen madre
FROM python:3.11-slim

#Configuracion para poder ver los logs de manera correcta
ENV PYTHONUNBUFFERED=1

#Directorio de trabajo (donde vamos a pararnos)
WORKDIR /crud

#COPIAR ARCHIVO DE DEPENDENCIAS
COPY requirements.txt .

#INSTALAR DEPENDENCIAS VIA pip
RUN pip install --no-cache-dir -r requirements.txt

#COPIAMOS CODIGO FUENTE DEL PROYECTO DENTRO DE LA IMAGEN
COPY crud/ .

# Arranca el servidor de desarrollo
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

