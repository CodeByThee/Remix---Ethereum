// SPDX-License-Identifier: MIT
pragma solidity <0.9.0;


// Creating the Contract 
contract StudentMarksManager { 
	// Creating the structure  
	// Student details 
	struct Student 
	{ 
		int ID; 
		string fName; 
		string lName; 
		int marks; 
	} 
 //Declaring the unique identifier
	address owner; 
	int public stdCount = 0; 
	mapping(int => Student) public stdRecords; 

 //Adding modifier function
	modifier onlyOwner 
	{ 
		require(owner == msg.sender); 
		_; 
	} 
    //Calling the constructor
	constructor() 
	{ 
		owner=msg.sender; 
	} 

	// Creating a function to add 
	// Adding the new records 
	function addNewRecords(int _ID, 
						string memory _fName, 
						string memory _lName, 
						int _marks) public onlyOwner 
	{ 
		// Increasing the count by 1 
		stdCount = stdCount + 1; 

		// Fetching the student details 
		// with the help of stdCount 
		stdRecords[stdCount] = Student(_ID, _fName, 
									_lName, _marks); 
	} 

	// Creating a function to add bonus marks 
	function bonusMarks(int _bonus) public onlyOwner 
	{ 
		stdRecords[stdCount].marks = 
					stdRecords[stdCount].marks + _bonus; 
	} 
} 
