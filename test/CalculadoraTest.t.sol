// SPDX-License-Identifier: MIT

pragma solidity 0.8.30;

import "../src/Calculadora.sol";
import "forge-std/Test.sol";

contract CalculadoraTest is Test{

    Calculadora calculadora;
    uint256 resultadoInicial = 100;
    address public admin = vm.addr(1);
    

    function setUp() public{
        calculadora = new Calculadora(resultadoInicial, admin);
    }

    function testAddition() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 58;
        uint256 resultado = calculadora.addition(firstNumber,secondNumber);
        assertEq(resultado, firstNumber + secondNumber );
    }

    function testFuzzingAddition(uint256 firstNumber, uint256 secondNumber) public{
        firstNumber = bound(firstNumber, 1, type(uint256).max / 2);
        secondNumber = bound(secondNumber, 1, type(uint256).max / 2);
        calculadora.addition(firstNumber,secondNumber);
    }

    function testBiggerNumberAddition() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 115792089237316195423570985008687907853269984665640564039457584007913129639935;
        vm.expectRevert();
        calculadora.addition(firstNumber,secondNumber);
        
    }

    function testSubtraction() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 58;
        uint256 resultado = calculadora.subtraction(firstNumber,secondNumber);
        assertEq(resultado, firstNumber - secondNumber );
    }

    function testSubtractionWithNegativeResult() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 60;
        vm.expectRevert();
        calculadora.subtraction(firstNumber,secondNumber);
        
    }

    function testMultiplication() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 58;
        uint256 resultado = calculadora.multiplier(firstNumber,secondNumber);
        assertEq(resultado, firstNumber * secondNumber );
    }

    function testDefaultDivision() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 58;
        vm.expectRevert();
        calculadora.division(firstNumber,secondNumber);
    
    }

    function testValidAdminDivision() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 58;
        vm.prank(admin);
        
        uint256 resultado = calculadora.division(firstNumber,secondNumber);
        assertEq(resultado, firstNumber / secondNumber );

        vm.stopPrank();
    
    }

     function testDivisionByZero() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 0;
        vm.prank(admin);
                
        uint256 resultado = calculadora.division(firstNumber,secondNumber);
        assertEq(resultado, 0);
        vm.stopPrank();
     }
    

    function testInvalidAdminDivision() public{
        uint256 firstNumber = 58;
        uint256 secondNumber = 58;
        address invalidAdmin = vm.addr(23);

        vm.prank(invalidAdmin);
        vm.expectRevert();
        calculadora.division(firstNumber,secondNumber);
        vm.stopPrank();
    
    }

    function testNotAdminSetOwner() public{
        address invalidAdmin = vm.addr(23);
        vm.prank(invalidAdmin);
        vm.expectRevert();
        calculadora.setOwner(vm.addr(24));
        vm.stopPrank();
    
    }

    function testAdminSetOwner() public{
        vm.prank(admin);
        calculadora.setOwner(vm.addr(24));
        vm.stopPrank();
    
    }

    function testZeroAddressAdminSetOwner() public{
        vm.prank(admin);
        vm.expectRevert();
        calculadora.setOwner(address(0));
        vm.stopPrank();
    
    }

    
    function testFuzzingDivision(uint256 firstNumber, uint256 secondNumber) public{
        
        vm.prank(admin);
        calculadora.division(firstNumber,secondNumber);
        vm.stopPrank();
    
    }
}