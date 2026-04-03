// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
========================================
Task 1: Inheritance
========================================
*/

// Base contract
contract Animal {
    string public animalType;

    constructor(string memory _type) {
        animalType = _type;
    }

    function speak() public pure virtual returns (string memory) {
        return "Animal makes a generic sound";
    }
}

// Child contract: Dog
contract Dog is Animal {
    constructor() Animal("Dog") {}

    function speak() public pure override returns (string memory) {
        return "Bark";
    }
}

// Child contract: Cat
contract Cat is Animal {
    constructor() Animal("Cat") {}

    function speak() public pure override returns (string memory) {
        return "Meow";
    }
}

/*
========================================
Task 2: Library
========================================
*/

// Library
library MathLib {
    event OperationPerformed(string operation, uint result);

    function sub(uint a, uint b) internal pure returns (uint) {
        require(a >= b, "Subtraction underflow");
        return a - b;
    }

    function multiply(uint a, uint b) internal pure returns (uint) {
        return a * b;
    }
}

// Contract using the library
contract Calculator {
    using MathLib for uint;

    event Calculation(string operation, uint result);

    function subtract(uint a, uint b) public returns (uint) {
        uint result = a.sub(b);
        emit Calculation("SUBTRACT", result);
        return result;
    }

    function multiplyNumbers(uint a, uint b) public returns (uint) {
        uint result = a.multiply(b);
        emit Calculation("MULTIPLY", result);
        return result;
    }
}