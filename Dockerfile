#nginx ka alpine slim image leni hai
FROM nginx:alpine-slim

#nginx ke html folder ke andar sari purani files ko delete karna hai
RUN rm-rf /usr/share/nginx/html/*

#local machine ke andar jo bhi build folder hai uske andar ki sari files ko copy karna hai nginx ke html folder ke andar
COPY ./build /usr/share/nginx/html

#container ke andar nginx ko expose karna hai port 80 pe
EXPOSE 80
#nginx ko start karna hai jab container run ho
CMD ["nginx", "-g", "daemon off;"]  

        
