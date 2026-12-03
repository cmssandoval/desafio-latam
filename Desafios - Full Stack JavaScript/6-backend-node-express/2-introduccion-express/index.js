// Importaciones
const { readFile, writeFile } = require('fs/promises');
const express = require('express');
const cors = require('cors');

// Creación de la instancia de Express
const app = express();

// Middlewares
app.use( express.json() );
app.use( cors() );

// Configuración de puerto de escucha para conexiones al servidor
const port = 5000;
app.listen(port, () => {
    console.log(`Servidor encendido en http://localhost:${ port }/`);
});

/**
* Definición de objeto Cancion.
* @typedef {Object} Cancion
* @property {String} id
* @property {String} titulo Nombre de la canción.
* @property {String} artista Artista principal asociado a la canción.
* @property {String} tono Tonalidad musical de la canción.
*/

// Funciones internas
/**
 * Realiza una lectura de las canciones dentro de repertorio.json
 * @async
 * @returns {Promise<Array<Object>>} Retorna un arreglo con las canciones
 */
const getCanciones = async () => {
    try {
        const response = await readFile('./repertorio.json', 'utf-8');
        const canciones = JSON.parse( response );
        return canciones;
    } catch ( error ) {
        throw new Error (`Error al obtener las canciones: ${ error }`);
    }
};

/**
 * Realiza la escritura de las canciones dentro de repertorio.json
 * @async
 * @param {Array<Cancion>} canciones Se pasa como argumento un arreglo con las canciones
 * @returns {Promise<Void>}
 */
const writeCanciones = async ( canciones ) => {
    writeFile('./repertorio.json', JSON.stringify( canciones , null, 4 ));
};

// Método GET de home (el index.html)
app.get('/', ( req, res ) => {
    res.sendFile( __dirname + '/index.html' );
});

// Método GET de '/canciones'
app.get('/canciones', async ( req, res ) => {
    const canciones = await getCanciones();
    return res.json( canciones );
});

// Método POST de '/canciones'
app.post('/canciones', async ( req, res ) => {
    //* Solución de tratamiento de datos descartada
    //* comentada en el README.
    //
    // const { id, titulo, artista, tono } = req.body;
    // const nuevaCancion = {
    //     id: String(id);
    //     titulo,
    //     artista,
    //     tono,
    // };
    
    const nuevaCancion = req.body;
    const canciones = await getCanciones();

    canciones.push( nuevaCancion );
    await writeCanciones( canciones );

    return res.status(201).json('Canción añadida correctamente');
});

// Método PUT de '/canciones/:id'
app.put('/canciones/:id', async ( req, res ) => {
    const id = req.params.id;
    const cancionModificada = req.body;

    const canciones = await getCanciones();
    
    const indiceCancion = canciones.findIndex( cancion => cancion.id === id );
    if( indiceCancion === -1 ) return res.status(404).json({ message: 'Canción no encontrada' });
    
    canciones.splice( indiceCancion, 1, cancionModificada );

    await writeCanciones( canciones );
    return res.json( canciones );
});

// Método DELETE de '/canciones/:id'
app.delete('/canciones/:id', async ( req, res ) => {
    const id = req.params.id;

    const canciones = await getCanciones();
    const cancion = canciones.find( cancion => cancion.id === id );

    if( !cancion ) return res.status(404).json({ message: 'Canción no encontrada' });

    const cancionesActualizadas = canciones.filter( cancion => cancion.id !== id );

    await writeCanciones( cancionesActualizadas );
    return res.json( cancionesActualizadas );
});