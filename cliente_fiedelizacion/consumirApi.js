
const BASE_URL = "http://localhost:8080";  

export async function MostrarPaises() {
    let respuesta = await fetch(`${BASE_URL}/pais`, {
        method: "GET",
        headers: {
            "Content-Type": "application/json"
        }
    });
    return await respuesta.json();
}

export async function MostrarDepartamentos() {
    let respuesta = await fetch(`${BASE_URL}/departamento`, {
        method: "GET",
        headers: {
            "Content-Type": "application/json"
        }
    });
    return await respuesta.json();
}


export async function MostrarCiudades() {
    let respuesta = await fetch(`${BASE_URL}/ciudad`, {
        method: "GET",
        headers: {
            "Content-Type": "application/json"
        }
    });
    return await respuesta.json();
}


export async function MostrarClientes() {
    let respuesta = await fetch(`${BASE_URL}/cliente`, {
        method: "GET",
        headers: {
            "Content-Type": "application/json"
        }
    });
    return await respuesta.json();
}


export async function CrearCliente(cliente) {
    let respuesta = await fetch(`${BASE_URL}/cliente`, {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(cliente)
    });
    return await respuesta.json();
}
