# DIXIT - Registro Inmutable de Compromisos Políticos

**Tagline:** "Lo prometido, inalterable. Lo dicho, inmutable."

---

## Descripcion del Proyecto

DIXIT es una plataforma descentralizada construida sobre Ethereum que permite a las fuerzas politicas registrar de forma **permanente e inalterable** sus plataformas, compromisos y posiciones ante temas centrales: salud, economia, educacion, seguridad, soberania, derechos de minorias, distribucion de la riqueza y representatividad.

Una vez subido a la blockchain, el compromiso queda **grabado a fuego**. Ningun partido puede modificarlo ni borrarlo. Los ciudadanos consultan la informacion de forma **libre, gratuita y sin necesidad de billeteras cripto**.

---

## Problematica que resuelve

| Problema | Descripcion |
|----------|-------------|
| Volatilidad del compromiso politico | Las plataformas electorales se editan retroactivamente o desaparecen |
| Fake news y manipulacion mediatica | Los medios hegemonicos distorsionan lo que los politicos prometieron |
| Falta de un archivo historico confiable | No existe una fuente unica, publica e incorruptible para auditar promesas |

---

## Arquitectura del Sistema

| Capa | Tecnologia | Funcion |
|------|------------|---------|
| Almacenamiento | IPFS | Documentos completos de plataformas politicas |
| Logica de negocio | Solidity / Ethereum | Registro inmutable de compromisos + timestamp |
| Consulta ciudadana | Frontend web (HTML/JS) | Lectura gratuita desde la blockchain |

---

## Smart Contract (Solidity)

### Funciones principales

| Funcion | Tipo | Descripcion |
|---------|------|-------------|
| `registrar(string _partido, string _tema, string _propuesta)` | Escritura | Guarda un compromiso en la blockchain (INMUTABLE) |
| `totalCompromisos()` | Lectura | Devuelve la cantidad total de compromisos registrados |
| `listaCompromisos(uint256)` | Lectura | Accede a un compromiso especifico por su indice |

### Caracteristicas de inmutabilidad

- No hay funcion `update`
- No hay funcion `delete`
- No hay funcion `set`
- `block.timestamp` automatico e inalterable
- Array publico auditable por cualquier ciudadano

---

## Stack Tecnologico

| Capa | Herramientas |
|------|---------------|
| Smart Contracts | Solidity ^0.8.20, Remix IDE |
| Almacenamiento descentralizado | IPFS |
| Frontend (futuro) | HTML/CSS/JS, Ethers.js |
| Red de despliegue | Sepolia (Testnet) -> Layer 2 (produccion) |

---

## Hoja de Ruta

| Fase | Entregable | Estado |
|------|------------|--------|
| Fase 0 | Smart contract en Solidity + compilacion en Remix | Completado |
| Fase 1 | Despliegue en Testnet Sepolia + frontend basico | En curso |
| Fase 2 | Control de identidad (soloPartidoAutorizado + EAS) | Proximo |
| Fase 3 | Migracion a Layer 2 + Abstraccion de Cuentas (ERC-4337) | Futuro |

---

## Segmentacion de Usuarios

| Usuario | Experiencia | MetaMask | Gas |
|---------|-------------|----------|-----|
| Ciudadano (consulta) | Web2 tradicional | No | No |
| Partido Politico (registro) | Web3 nativa | Si | Si |

> El ciudadano comun entra a DIXIT como entra a cualquier pagina web. La auditoria civica tiene barrera de entrada cero.

---

## Analisis de Riesgos

| Riesgo | Mitigacion |
|--------|-------------|
| Suplantacion de identidad | Fase 2: Modificador `soloPartidoAutorizado` + EAS |
| Gas caro en Mainnet | Fase 3: Migracion a Layer 2 (Arbitrum/Optimism) |
| Error tipografico | Doble confirmacion + "Fe de erratas" |

---

## Licencia

MIT

---

## Autor

[Tu Nombre] - ETH Kipu - Ethereum Developer Pack (Nivel Inicial)

---

## Enlaces

- [Remix IDE](https://remix.ethereum.org/)
- [Documentacion de Solidity](https://docs.soliditylang.org/)

---

**DIXIT - Lo prometido, inalterable. Lo dicho, inmutable.**