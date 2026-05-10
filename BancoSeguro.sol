// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BancoSeguro {
    mapping(address => uint256) public balances;

    function depositar() public payable {
        balances[msg.sender] += msg.value;
    }

    function retirar() public {
        uint256 monto = balances[msg.sender];
        require(monto > 0, "Sin fondos");

        // ✅ CORRECTO: actualiza ANTES de enviar
        balances[msg.sender] = 0;

        (bool exito, ) = msg.sender.call{value: monto}("");
        require(exito, "Fallo el envio");
    }
}