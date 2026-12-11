# Calculadora Inteligente con Foundry (`Calculadora.sol`)

Proyecto de contrato inteligente desarrollado en **Solidity (`0.8.30`)** y probado con el framework **Foundry**. Implementa operaciones aritméticas básicas (`addition`, `subtraction`, `multiplier`, `division`) con almacenamiento del último resultado, registro de eventos, control de acceso (`onlyOwner`) y una suite completa de pruebas unitarias y de *fuzzing*.

## 🚀 Características Principales

* **Operaciones Aritméticas con Estado:** Ejecuta suma, resta, multiplicación y división sobre `uint256`, guardando automáticamente el resultado en la variable pública `resultado`.
* **Control de Acceso (`onlyOwner`):** Restringe la ejecución de `division` y la transferencia de propiedad (`setOwner`) exclusivamente al administrador del contrato.
* **Manejo Seguro de División por Cero:** En `division`, si `secondNumber == 0`, devuelve `0` de forma controlada sin revertir la transacción.
* **Trazabilidad mediante Eventos:** Emite un evento específico tras cada operación matemática exitosa (`additionEvent`, `subtractionEvent`, `multiplierEvent`, `divisionEvent`).
* **Suite de Pruebas con Foundry:** Incluye pruebas unitarias, casos borde (*overflow*, *underflow*, división por cero, dirección cero), validación de permisos con `vm.prank` y pruebas de *fuzzing* con `bound`.

## 📂 Estructura del Proyecto

```text
├── src/
│   └── Calculadora.sol          # Contrato inteligente principal
├── test/
│   └── CalculadoraTest.t.sol    # Suite de pruebas unitarias y fuzzing con Forge
└── README.md                    # Documentación del proyecto
```

## 🛠️ Especificaciones Técnicas del Contrato (`Calculadora.sol`)

* **Lenguaje:** Solidity `0.8.30`
* **Licencia:** MIT
* **Framework:** [Foundry](https://book.getfoundry.sh/)

### Variables de Estado

| Tipo | Identificador | Visibilidad | Descripción |
| :--- | :--- | :--- | :--- |
| `uint256` | `resultado` | `public` | Almacena el valor inicial (`resultadoInicial`) y el resultado de la última operación ejecutada. |
| `address` | `owner` | `public` | Dirección del administrador autorizada para ejecutar `division` y `setOwner`. |

### Modificadores

| Modificador | Descripción |
| :--- | :--- |
| `onlyOwner` | Verifica que `msg.sender == owner`; de lo contrario revierte con `"Not allowed"`. |

### Eventos

| Evento | Parámetros | Descripción |
| :--- | :--- | :--- |
| `additionEvent` | `uint256 firstNumber, uint256 secondNumber, uint256 resultado` | Se emite al ejecutar `addition`. |
| `subtractionEvent` | `uint256 firstNumber, uint256 secondNumber, uint256 resultado` | Se emite al ejecutar `subtraction`. |
| `multiplierEvent` | `uint256 firstNumber, uint256 secondNumber, uint256 resultado` | Se emite al ejecutar `multiplier`. |
| `divisionEvent` | `uint256 firstNumber, uint256 secondNumber, uint256 resultado` | Se emite al ejecutar `division` (con `secondNumber != 0`). |

### Funciones

| Función | Visibilidad | Modificadores | Parámetros / Retorno | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `constructor` | `public` | — | `(uint256 resultadoInicial, address owner_)` | Inicializa `resultado` y asigna el `owner` del contrato. |
| `addition` | `public` | — | `(uint256 firstNumber, uint256 secondNumber) returns (uint256)` | Suma ambos números, actualiza `resultado` y emite `additionEvent`. |
| `subtraction` | `public` | — | `(uint256 firstNumber, uint256 secondNumber) returns (uint256)` | Resta `firstNumber - secondNumber`, actualiza `resultado` y emite `subtractionEvent`. |
| `multiplier` | `public` | — | `(uint256 firstNumber, uint256 secondNumber) returns (uint256)` | Multiplica ambos números, actualiza `resultado` y emite `multiplierEvent`. |
| `division` | `public` | `onlyOwner` | `(uint256 firstNumber, uint256 secondNumber) returns (uint256)` | Devuelve `0` si el divisor es `0`; de lo contrario divide, actualiza `resultado` y emite `divisionEvent`. |
| `setOwner` | `public` | `onlyOwner` | `(address newOwner)` | Transfiere la propiedad a `newOwner` validando que no sea `address(0)`. |

## 🧪 Cobertura de Pruebas (`CalculadoraTest.t.sol`)

La suite de pruebas verifica los siguientes escenarios:

* **Suma:** Suma estándar (`testAddition`), *fuzzing* acotado con `bound` (`testFuzzingAddition`) y reversión por *overflow* (`testBiggerNumberAddition`).
* **Resta:** Resta estándar (`testSubtraction`) y reversión por *underflow* cuando `secondNumber > firstNumber` (`testSubtractionWithNegativeResult`).
* **Multiplicación:** Multiplicación estándar (`testMultiplication`).
* **División:** Reversión sin permisos (`testDefaultDivision` y `testInvalidAdminDivision`), división autorizada por `admin` (`testValidAdminDivision`), división por cero retornando `0` (`testDivisionByZero`) y *fuzzing* de división (`testFuzzingDivision`).
* **Gestión de Propiedad:** Cambio exitoso de dueño (`testAdminSetOwner`), bloqueo a usuarios no autorizados (`testNotAdminSetOwner`) y reversión ante `address(0)` (`testZeroAddressAdminSetOwner`).

## ⚙️ Comandos de Foundry

Este proyecto utiliza **Foundry** (Forge, Cast, Anvil y Chisel). Consulta la [documentación oficial de Foundry](https://book.getfoundry.sh/ "Foundry documentation") para más detalles.

### Compilar el proyecto
```shell
forge build
```

### Ejecutar los tests
```shell
forge test
```

### Ver reporte de cobertura de tests
```shell
forge coverage
```

### Formatear el código Solidity
```shell
forge fmt
```

### Generar snapshot de gas
```shell
forge snapshot
```

### Levantar nodo local (Anvil)
```shell
anvil
```

### Desplegar el contrato
```shell
forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

## 📄 Licencia

Este proyecto está bajo la Licencia **MIT**.