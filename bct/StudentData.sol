// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentData {

    struct Student {
        uint256 rollno;
        string name;
        uint256 marks;
    }

    Student[] public students;

    function addStudent(uint256 _rollno, string memory _name, uint256 _marks) public {
        Student memory newStudent = Student(_rollno, _name, _marks);
        students.push(newStudent);
    }

    function getStudentCount() public view returns (uint256) {
        return students.length;
    }

    function getStudent(uint256 index) public view returns (uint256, string memory, uint256) {
        require(index < students.length, "Invalid index");
        Student memory s = students[index];
        return (s.rollno, s.name, s.marks);
    }

    fallback() external payable { }

    receive() external payable { }
}
