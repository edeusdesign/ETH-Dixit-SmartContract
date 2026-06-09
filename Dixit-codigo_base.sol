// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Dixit {
    
    // Estructura que define cada compromiso político
    struct Compromiso {
        string partido;       // Nombre de la fuerza política
        string tema;          // Salud, Economía, Educación, Soberanía, etc.
        string propuesta;     // Texto del compromiso o hash de IPFS
        uint256 fecha;        // Timestamp automático del bloque
    }
    
    // Array público donde se almacenan TODOS los compromisos (inmutables)
    Compromiso[] public listaCompromisos;
    
    // Función de ESCRITURA: el partido registra su compromiso en la blockchain
    // Una vez ejecutada, NO existe función de modificar ni borrar
    function registrar(
        string memory _partido,
        string memory _tema,
        string memory _propuesta
    ) public {
        listaCompromisos.push(Compromiso({
            partido: _partido,
            tema: _tema,
            propuesta: _propuesta,
            fecha: block.timestamp
        }));
    }
    
    // Función de LECTURA: cualquier ciudadano puede consultar gratis
    function totalCompromisos() public view returns (uint256) {
        return listaCompromisos.length;
    }
}