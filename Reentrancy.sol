// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ❌ Contrato VULNERABLE — solo para aprendizaje
contract BancoVulnerable {
    mapping(address => uint256) public balances;

    function depositar() public payable {
        balances[msg.sender] += msg.value;
    }

    function retirar() public {
        uint256 monto = balances[msg.sender];
        require(monto > 0, "Sin fondos");

        // ❌ ERROR: envía ETH ANTES de actualizar el balance
        (bool exito, ) = msg.sender.call{value: monto}("");
        require(exito, "Fallo el envio");

        balances[msg.sender] = 0; // Esta línea llega tarde
    }
}