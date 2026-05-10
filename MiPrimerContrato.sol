// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MiPrimerContrato {
    
    // Variable de estado — se guarda en la blockchain
    string public mensaje;
    address public propietario;
    
    // Constructor — se ejecuta UNA sola vez al desplegar
    constructor() {
        mensaje = "Hola desde la blockchain!";
        propietario = msg.sender;
    }
    
    // Función para cambiar el mensaje
    function cambiarMensaje(string memory nuevoMensaje) public {
        require(msg.sender == propietario, "Solo el propietario puede cambiar el mensaje");
        mensaje = nuevoMensaje;
    }
    
    // Función para leer el mensaje
    function leerMensaje() public view returns (string memory) {
        return mensaje;
    }
}