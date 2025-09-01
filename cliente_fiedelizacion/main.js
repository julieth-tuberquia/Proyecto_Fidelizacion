import { MostrarPaises, MostrarDepartamentos, MostrarCiudades, CrearCliente } from "./api.js";

document.addEventListener("DOMContentLoaded", async function () {
    const paisSelect = document.getElementById('pais');
    const departamentoSelect = document.getElementById('departamento');
    const ciudadSelect = document.getElementById('ciudad');
    const tipoDocSelect = document.getElementById('tipoDoc');
    const nombreInput = document.querySelector("input[name='Nombre_cliente']");
    const apellidosInput = document.querySelector("input[name='Apellidos_cliente']");
    const numeroInput = document.querySelector("input[name='Numero']");
    const direccionInput = document.querySelector("input[name='Direccion']");
    const marcaSelect = document.getElementById('marca');

   
    async function cargarPaises() {
        let paises = await MostrarPaises();
        paisSelect.innerHTML = '<option value="">-- Selecciona un país --</option>';
        paises.forEach(p => {
            let option = document.createElement('option');
            option.value = p.codigoPais;   
            option.textContent = p.nombrePais;
            paisSelect.appendChild(option);
        });
    }

    
    paisSelect.addEventListener('change', async function () {
        let paisId = paisSelect.value;
        let departamentos = await MostrarDepartamentos(); 
       
        departamentos = departamentos.filter(d => d.codigoPais == paisId);

        departamentoSelect.innerHTML = '<option value="">-- Selecciona un departamento --</option>';
        departamentos.forEach(d => {
            let option = document.createElement('option');
            option.value = d.codigoDepartamento;
            option.textContent = d.nombreDepartamento;
            departamentoSelect.appendChild(option);
        });

        
        ciudadSelect.innerHTML = '<option value="">-- Selecciona una ciudad --</option>';
    });

    
    departamentoSelect.addEventListener('change', async function () {
        let departamentoId = departamentoSelect.value;
        let ciudades = await MostrarCiudades(); 
      
        ciudades = ciudades.filter(c => c.codigoDepartamento == departamentoId);

        ciudadSelect.innerHTML = '<option value="">-- Selecciona una ciudad --</option>';
        ciudades.forEach(c => {
            let option = document.createElement('option');
            option.value = c.codigoCiudad;
            option.textContent = c.nombreCiudad;
            ciudadSelect.appendChild(option);
        });
    });

   
    document.querySelector(".form").addEventListener("submit", async function(event) {
        event.preventDefault();

        const nuevoCliente = {
            cedula: numeroInput.value,
            tipoIdentificacion: tipoDocSelect.value,
            nombreCliente: nombreInput.value,
            apellidosCliente: apellidosInput.value,
            direccion: direccionInput.value,
            codigoCiudad: ciudadSelect.value,
            marca: marcaSelect.value
        };

        
        if (Object.values(nuevoCliente).includes("")) {
            alert("Por favor, completa todos los campos.");
            return;
        }

        try {
            let clienteCreado = await CrearCliente(nuevoCliente);
            alert("✅ Cliente registrado con éxito: " + clienteCreado.nombreCliente);
        } catch (error) {
            alert("❌ Error al registrar cliente: " + error);
        }
    });

   
    cargarPaises();
});
