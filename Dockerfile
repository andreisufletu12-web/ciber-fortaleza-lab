FROM python:3.9-slim

# Instalamos PyBuilder para que el comando 'pyb' funcione en el pipeline 
RUN pip install pybuilder flake8

WORKDIR /app
COPY . .

# El puerto interno sigue siendo 5000; Jenkins lo mapeará al 8443 
EXPOSE 5000

# Comando por defecto para el contenedor desplegado
CMD ["python", "src/main/python/inventory.py"]
