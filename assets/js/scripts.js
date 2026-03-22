// Selectores de elementos del DOM
const input = document.getElementById('input-tareas');
const boton = document.getElementById('boton-agregar');
const tablaTareas = document.getElementById('tabla-tareas');
const tablaTareasRealizadas = document.getElementById('tabla-tareas-realizadas');

const conTotal      = document.getElementById('contador-total-tareas');
const conRealizadas = document.getElementById('contador-tareas-realizadas');

// Arreglos de tareas
const tareas = [
    { id: 39, descripcion: "Revisar el correo", realizada: false},
    { id: 78, descripcion: "Hacer aseo de la casa", realizada: false},
    { id: 16, descripcion: "Organizar fiesta del viernes", realizada: false},
];
const tareasRealizadas = [];

// Función render de las listas de tareas
function renderTareas(){
    let templateTareas = "";
    for(let tarea of tareas){
        templateTareas +=`
        <tr>
            <td>${tarea.id}</td>
            <td class="ps-2 text-start">${tarea.descripcion}</td>
            <td><input type="checkbox" value="${tarea.realizada}" onclick="
                realizarTarea(${tarea.id})
            "></td>
            <td><button class="btn" onclick="
                eliminarTarea(${tarea.id})
            ">❌</button></td>
        </tr>
        `;
    }

    let templateTareasRealizadas = "";
    for(let tarea of tareasRealizadas){
        templateTareasRealizadas +=`
        <tr>
            <td>${tarea.id}</td>
            <td class="ps-2 text-start realizada">${tarea.descripcion}</td>
            <td><input type="checkbox" value="${tarea.realizada}"
                checked="checked" disabled="disabled"></td>
            <td><button class="btn" onclick="
                eliminarTareaRealizada(${tarea.id})
            ">❌</button></td>
        </tr>
        `;
    }

    tablaTareas.innerHTML = templateTareas;
    tablaTareasRealizadas.innerHTML = templateTareasRealizadas;
    conTotal.innerHTML = tareas.length;
    conRealizadas.innerHTML = tareasRealizadas.length;
}

// Función eliminar tarea
function eliminarTarea(id){
    const indice = tareas.findIndex((ele) => ele.id === id);
    if (indice !== -1){
        tareas.splice(indice,1);
    }
    renderTareas();
}

// Función eliminar tarea realizada
function eliminarTareaRealizada(id){
    const indice = tareasRealizadas.findIndex((ele) => ele.id === id);
    if (indice !== -1){
        tareasRealizadas.splice(indice,1);
    }
    renderTareas();
}

// Función realizar tarea
function realizarTarea(id){
    const indice = tareas.findIndex((ele) => ele.id === id);
    const tareaRealizada = tareas.splice(indice,1)[0];
    tareaRealizada.realizada = true;
    tareasRealizadas.push(tareaRealizada);

    renderTareas();
}

// Arreglo de números para generar IDs
const numeros = Array.from({length: 100}, (_, i) => i + 1);

// Función agregar tarea
function agregarTarea() {
    if (input.value !== '') {
        // Barajado de números
        for (let i = numeros.length - 1; i > 0; i--) {
            let j = Math.floor(Math.random() * (i + 1));
            [numeros[i], numeros[j]] = [numeros[j], numeros[i]];
        }
        const aleatorio = numeros[0];

        // Creación de nuueva tare, inclusión a arreglo tareas y reset de input value
        const nuevaTarea = {id: aleatorio, descripcion: input.value, realizada: false};
        tareas.push(nuevaTarea);
        input.value = "";

        // Llamado a función render
        renderTareas();
    }
}

// Event listener de botón "Agregar"
boton.addEventListener('click', agregarTarea);

// Inclusión de funcionalidad para detectar tecla enter presionada en el input
input.addEventListener('keydown', (event) => {
    if (event.key === "Enter") {
        event.preventDefault();
        boton.click();
    }
});

renderTareas();