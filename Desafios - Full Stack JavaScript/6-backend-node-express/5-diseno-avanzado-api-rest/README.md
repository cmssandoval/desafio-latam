# Desafío de Diseño Avanzado de API REST

- Este desafío se enfoca en el uso de técnicas como HATEOAS, filtros y paginación mediante elementos del objeto request y el uso del paquete pg-format para consultas con parametrización avanzada.
- Desde este desafío comencé a explorar paquetes de npm que me resultaran útiles, y en este caso particular utilicé un logger, Winston, para agilizar el debug.

## Tienda de joyas
This is my response to the **Desafio 5 - Tienda de joyas**. It was developed to demonstrate the correct implementation of the following requirements:

- HATEOAS API REST structure.
- Data length limiting, data pagination, and data ordering via http request query string.
- Data filtering via http request query string.
- Reports generation implemented via middlewares.
- Error handling using try/catch sentences and throw statement.
- Use of parameterized queries to avoid SQL Injections Attacks.

## How to use (Dev Mode)
1. Before anything, to use this app you should have:
    - Postgres installed.
    - Database joyas created.
    
        ```postgres
        CREATE DATABASE joyas;
        \c joyas
        ```

    - Table inventario created and filled with corresponding data.
    
        ```postgres
        CREATE TABLE inventario (
            id SERIAL,
            nombre VARCHAR(50),
            categoria VARCHAR(50),
            metal VARCHAR(50),
            precio INT,
            stock INT
        );

        INSERT INTO inventario values
        (DEFAULT, 'Collar Heart', 'collar', 'oro', 20000 , 2),
        (DEFAULT, 'Collar History', 'collar', 'plata', 15000 , 5),
        (DEFAULT, 'Aros Berry', 'aros', 'oro', 12000 , 10),
        (DEFAULT, 'Aros Hook Blue', 'aros', 'oro', 25000 , 4),
        (DEFAULT, 'Anillo Wish', 'aros', 'plata', 30000 , 4),
        (DEFAULT, 'Anillo Cuarzo Greece', 'anillo', 'oro', 40000 , 2);
        ```
    
2. Clone, or download the repository.

3. Create a .env file in the backend and the frontend directories following the examples in each directory, in this file, you can change the PORT and postgres credentials and configuration if its needed.

4. In two different terminals, open both backend and frontend directories as root paths.

5. Run the following command:

    ```bash
    $ npm install
    ```
    
6. After, start the app with the following command:

    ```bash
    $ npm run dev
    ```

7. Visit **http://localhost:5173** to see the home page. This page allow you to:
    - See all Joyas.
    - Order Joyas by id ASC and DESC.
    - Search Joyas by name.

9. The pagination options, available via query parameters, are **limits**, **order_by**, and **page**. Here are some examples:
    - **http://localhost:3000/joyas?limits=3**
    - **http://localhost:3000/joyas?order_by=nombre_desc**
    - **http://localhost:3000/joyas?order_by=precio_asc**
    - **http://localhost:3000/joyas?limits=2&page=2**

10. Visit **http://localhost:3000/joyas/filtros** to see a JSON containing all the Joyas fetched from the database, as joyas/, but you can use filter options via query params instead of pagination options. Also, this route does not have implemented HATEOAS pattern yet.

11. The filter options, available via query parameters, are **precio_max**, **precio_min**, **categoria**, **metal**, and **nombre**. Here are some examples:
    - **http://localhost:3000/joyas/filtros?precio_min=25000&precio_max=30000**
    - **http://localhost:3000/joyas/filtros?categoria=aros**
    - **http://localhost:3000/joyas/filtros?metal=oro**
    - **http://localhost:3000/joyas/filtros?nombre=anillo**

<h4 style="color: lime; font-style: italic;">> Thank you for reading this README.</h4>