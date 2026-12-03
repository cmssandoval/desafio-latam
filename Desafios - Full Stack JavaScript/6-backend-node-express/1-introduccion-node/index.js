const { registrar, leer, vaciar } = require('./operaciones.js');

/**
 * Variable que almacena los argumentos introducidos en la línea de comandos,
 * quitándole los primeros dos argumentos(Ruta de Node, Ruta del archivo JS).
 */
const comandos = process.argv.slice(2);

// VALIDACIONES:

// Valida que los comandos introducidos puedan ser solo registrar, leer o vaciar.
if ( ( comandos[0] != 'registrar' ) && ( comandos[0] != 'leer' ) && (comandos[0] != 'vaciar') ) {
    console.log("[ERROR]: Debes ingresar un comando válido (registrar|leer|vaciar)");
    return;
}

// Valida que el comando registrar se pueda ejecutar solo con los argumentos solicitados, ni más ni menos. 
if ( ( comandos[0] === 'registrar' ) && ( ( comandos.length < 6 ) || ( comandos.length > 6 ) ) ) {
    console.log("[ERROR]: Faltan o sobran argumentos para registrar una nueva cita (nombre, edad, tipo, color, enfermedad)");
    return;
}

// Validación para ejecutar el comando registrar exitosamente.
if ( ( comandos[0] === 'registrar' ) && ( comandos.length === 6 ) ) {
    registrar(comandos[1], comandos[2], comandos[3], comandos[4], comandos[5]);
}

// Validación para ejecutar el comando leer exitosamente.
if ( comandos[0] === 'leer' ) {
    leer();
}

// Validación para ejecutar el comando vaciar exitosamente (esto lo agregué de manera opcional al desafío).
if ( comandos[0] === 'vaciar' ) {
    vaciar();
}