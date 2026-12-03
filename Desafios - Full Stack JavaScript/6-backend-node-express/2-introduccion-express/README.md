# Desafío de Express Js

- Este desafío se enfoca en el uso Express Js para la creación de un servidor básico en un archivo `.js` que interactúa con el sistema manipulando información en `.json` a través de peticiones http que realiza un cliente en `.html`

## Mi Repertorio - Carlos Macías Sandoval

- Esta es mi entrega para el desafío de Mi Repertorio, el cual es una aplicación que permite crear, leer, actualizar y eliminar canciones almacenadas en un archivo JSON.

- El frontend (index.html) fue entregado por Desafío Latam y no es de mi propiedad.

- El backend lo desarrollé utilizando Express Js.

## Cómo usar la aplicación
1. Si no existe la carpeta **node_modules**, ejecutar en la terminal ubicandonos en la ruta raíz del proyecto:

    ```bash
    $ npm install express cors
    ```
2. Con express y cors instalado, levantar el servidor ejecutando:

    ```bash
    $ npm run start
    ```

## Consideraciones para la evaluación

1. Evité una estructura de directorios compleja y decidí mantener todos los archivos en el mismo directorio para que sea sencillo y directo el proceso de evaluación.

2. Mantuve el formato de archivos JavaScript en CommonJS para simplificar el uso de **"__dirname"** al enviar páginas HTML como respuesta de una petición GET, ya que con ES Modules cambia un poco.

3. En **index.html:119:16**, convertí a string el id generado porque en algún punto en las funciones de editar o preparar la canción, el id era tratado como texto, a pesar de ser enviado como número en la petición POST, lo que generaba inconsistencia en el tipo de dato al realizar distintas operaciones en la aplicación.

    Entiendo que igual podía hacer la conversión en el método POST dentro de index.js, lo cual está comentado en el código **(index.js:67:5)**.

    ```JavaScript
    // Pasando de esto:
    const id = Math.floor(Math.random() * 9999)
    // A esto:
    const id = String(Math.floor(Math.random() * 9999))
    ```

4. Intenté documentar lo mejor posible mi código, espero que sea de utilidad, sino, agradecería feedback al respecto.
---
<h4 style="color: lime; font-style: italic;">Muchas gracias corrector por tomarse el tiempo de leer este README.</h4>