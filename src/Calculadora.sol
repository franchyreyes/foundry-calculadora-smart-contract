// SPDX-License-Identifier: MIT

pragma solidity 0.8.30;


contract Calculadora {

    uint256 public resultado;
    address public owner;

    constructor(uint256 resultadoInicial, address owner_) {
        resultado = resultadoInicial;
        owner = owner_;
    }

    // event
    event additionEvent(uint256 firstNumber, uint256 secondNumber, uint256 resultado);
    event subtractionEvent(uint256 firstNumber, uint256 secondNumber, uint256 resultado);
    event multiplierEvent(uint256 firstNumber, uint256 secondNumber, uint256 resultado);
    event divisionEvent(uint256 firstNumber, uint256 secondNumber, uint256 resultado);

    // modifier

    modifier onlyOwner() {
        require(msg.sender == owner, "Not allowed");
        _;
    }

    function addition(uint256 firstNumber, uint256 secondNumber) public returns (uint256 resultado_) {
        resultado_ = firstNumber + secondNumber;
        resultado = resultado_;

        emit additionEvent(firstNumber, secondNumber, resultado_);
    }

    function subtraction(uint256 firstNumber, uint256 secondNumber) public returns (uint256 resultado_) {
        resultado_ = firstNumber - secondNumber;
        resultado = resultado_;

        emit subtractionEvent(firstNumber, secondNumber, resultado_);
    }

    function multiplier(uint256 firstNumber, uint256 secondNumber) public returns (uint256 resultado_) {
        resultado_ = firstNumber * secondNumber;
        resultado = resultado_;

        emit multiplierEvent(firstNumber, secondNumber, resultado_);
    }

    function division(uint256 firstNumber, uint256 secondNumber) public onlyOwner returns (uint256 resultado_) {
        if (secondNumber == 0) {
            return 0;
        }
        resultado_ = firstNumber / secondNumber;
        resultado = resultado_;

        emit divisionEvent(firstNumber, secondNumber, resultado_);
    }

    function setOwner(address newOwner) public onlyOwner {
        require(newOwner != address(0), "zero address");
        owner = newOwner;
    }
}