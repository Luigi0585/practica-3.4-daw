#Capa base de nuestra imagen
FROM nginx:1.31.10

RUN apt-get update && apt-get install -y git && apt-get clean && rm -rf /var/lib/apt/lists/* 

#Capa de copia de archivos de la aplicación web
RUN git clone https://github.com/josejuansanchez/2048.git && mv 2048/* /usr/share/nginx/html

#Otros comandos:    
##ADD ...
#COPY ...
#CMD
#ENTRYPOINT

CMD ["nginx", "-g", "daemon off;"]


#Dentro de la terminal:
#Meterme dentro del repositorio de este proyecto
#docker build -t 2048:1.0 .
#docker images
#Se detiene la ejecución de la imagen actual mediante un comando (¿cual?).
#docker run -d -p 80:80 2048:1.0

#Para la siguiente práctica:
#docker build -t minombreimagengithub/2048:latest .  #Creo que es nombre de la imagen que he creado, pero no estoy seguro.

#docker build -t luisgonzaleztrujillo/2048:latest .
#docker build -t luisgonzaleztrujillo/2048:1.0 .
#docker login
#docker push luisgonzaleztrujillo/2048:1.0 
#docker push luisgonzaleztrujillo/2048:latest          

#No me funciona (rechaza la conexión): https://52.1.217.135/

#¿Qué se hace después de esto?