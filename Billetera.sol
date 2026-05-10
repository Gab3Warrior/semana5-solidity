// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Billetera {
    
    address public propietario;
    
    event Deposito(address indexed quien, uint256 monto);
    event Retiro(address indexed quien, uint256 monto);
    
    constructor() {
        propietario = msg.sender;
    }
    
    // Recibir ETH
    receive() external payable {
        emit Deposito(msg.sender, msg.value);
    }
    
    // Ver balance
    function verBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    // Retirar ETH — solo el propietario
    function retirar(uint256 monto) public {
        require(msg.sender == propietario, "Solo el propietario puede retirar");
        require(monto <= address(this).balance, "Fondos insuficientes");
        
        (bool exito, ) = payable(msg.sender).call{value: monto}("");
require(exito, "Transferencia fallida");
        emit Retiro(msg.sender, monto);
    }
}