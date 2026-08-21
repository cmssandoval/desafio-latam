const fs = require('fs');

/**
 * Función para leer el archivo JSON de citas y convertir los datos a un objeto JavaScript.
 * @returns {Array<Object>}
 */
const getCitas = () => {
    return JSON.parse(fs.readFileSync('./citas.json', 'utf-8'));
};

/**
 * Función para escribir el arreglo listaCitas en el archivo JSON convirtiendo los datos a JSON.
 * @param {Array<Object>} listaCitas arreglo de citas en formato JavaScript.
 */
const enviarCitas = (listaCitas) => {
    fs.writeFileSync('./citas.json', JSON.stringify(listaCitas, null, 4));
};

/**
 * Esta función registra citas médicas para mascotas en una veterinaria.
 * @param {String} nombre nombre de la mascota.
 * @param {String} edad edad de la mascota en años. Ejemplo: "2 años" 
 * @param {String} tipo tipo de animal.
 * @param {String} color color de la mascota.
 * @param {String} enfermedad indicar si tiene enfermedades y cuáles.
 */
const registrar = ( nombre, edad, tipo, color, enfermedad ) => {
    console.log('Registrando cita...');

    let listaCitas = getCitas()

    if ( !nombre || !edad || !tipo || !color || !enfermedad ) {
        return;
    }

    let nuevaCita = {
        nombre,
        edad,
        tipo,
        color,
        enfermedad 
    };
    
    const detectarDuplicado = listaCitas.some((cita) => {
        const keysCita = Object.keys(cita);

        return keysCita.every((key) => cita[key] === nuevaCita[key]);
    });
    
    if (detectarDuplicado) {
        console.log('[ERROR]: La cita ingresada ya existe');
        return;
    }

    listaCitas.push(nuevaCita);

    enviarCitas(listaCitas);
    console.log('Cita registrada exitosamente: ', nuevaCita);
};

/**
 * Función para manejar la lectura de citas y mostrarlas en consola.
 */
const leer = () => {
    let listaCitas = getCitas()

    console.log('Consultando citas...');

    if ( listaCitas.length <= 0 ) {
        console.log('No hay citas agendadas');
        return;
    }

    console.log(listaCitas);
};

/**
 * Función para vaciar las citas y mostrarlo en consola.
 */
const vaciar = () => {
    let listaCitas = getCitas();

    if ( listaCitas.length <= 0 ) {
        console.log('[ERROR]: No hay citas que borrar');
        return;
    }

    listaCitas = [];
    enviarCitas(listaCitas);
    console.log('Todas las citas han sido eliminadas exitosamente');
};

module.exports = { registrar, leer, vaciar };