import { propiedades_venta, propiedades_alquiler } from "./data.js";
import { renderPropiedades } from "./renderPropiedades.js";

const divVenta = document.querySelector('#divVenta');
const divAlquiler = document.querySelector('#divAlquiler');

if (divVenta) {
    renderPropiedades(propiedades_venta, divVenta);
} else if(divAlquiler) {
    renderPropiedades(propiedades_alquiler, divAlquiler);
}