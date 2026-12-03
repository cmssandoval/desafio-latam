# Desafío de Introducción a Node

- Este desafío se enfoca en el uso de módulos nativos de Node para la creación de un programa de CLI que interactúa con el File System del sistema operativo.

## Veterinaria JS - Node JS
Esta es la respuesta al desafío de Veterinaria JS, el cual permite evaluar:
- Ejecución de scripts desde la terminal.
- Creación y lectura de archivos con el módulo File System.
- Manejo de importaciones y exportaciones en Node JavaScript con Módulos CommonJS.
- Utilización de argumentos escritos en la línea de comandos.

Este proyecto ha sido documentado con [JSDoc](https://jsdoc.app/) en los dos archivos JavaScipt que lo componen para legibilidad de su contenido.


## Comandos incluidos
1. **Registrar:** Permite registrar una cita a la veterinaria con el siguiente formato
```
node ./index.js registrar [nombre] [edad] [tipo] [color] [enfermedad]
```
*Ejemplos de registro:*
```
node ./index.js registrar pelusa "4 años" gato blanco vomitos
node ./index.js registrar Jimbo "1 año" perro gris indigestion
node ./index.js registrar Lucky "10 años" perro amarillo decaimiento
```
---
2. **Leer:** Permite leer todas las citas registradas.
```
node ./index.js leer
```
---
3. **Vaciar:** Permite vaciar todas las citas registradas.
```
node ./index.js vaciar
```
