export function renderPropiedades(arreglo, selector) {

    let template = "";

    for (const propiedad of arreglo) {

        template += `
        <div class="col-md-4 mb-4">
            <div class="card">
                <img
                    src="${propiedad.src}"
                    class="card-img-top"
                    alt="Imagen del departamento"
                />
                <div class="card-body">
                    <h5 class="card-title">
                        ${propiedad.nombre}
                    </h5>
                    <p class="card-text">
                        ${propiedad.descripcion}
                    </p>
                    <p>
                        <i class="fas fa-map-marker-alt"></i> ${propiedad.ubicacion}
                    </p>
                    <p>
                        <i class="fas fa-bed"></i> ${propiedad.habitaciones} 
                        ${propiedad.habitaciones !== 1 ? 'Habitaciones' : 'Habitación'} |
                        <i class="fas fa-bath"></i> ${propiedad.banios}
                        ${propiedad.banios !== 1 ? 'Baños' : 'Baño'}
                    </p>
                    <p><i class="fas fa-dollar-sign"></i> ${propiedad.costo}</p>

                    <p class="${propiedad.smoke ? 'text-success' : 'text-danger'}">
                        ${propiedad.smoke ? 
                        '<i class="fas fa-smoking"></i> Permitido fumar' : 
                        '<i class="fas fa-smoking-ban"></i> No se permite fumar'}
                    </p>

                    <p class="${propiedad.pets ? 'text-success' : 'text-danger'}">
                        ${propiedad.pets ? 
                        '<i class="fas fa-paw"></i> Mascotas permitidas' : 
                        '<i class="fa-solid fa-ban"></i> No se permiten mascotas'}
                    </p>

                </div>
            </div>
        </div>
        `;
    }
    
    selector.innerHTML = template;
}