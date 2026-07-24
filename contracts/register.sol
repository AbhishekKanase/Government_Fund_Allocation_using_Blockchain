// SPDX-License-Identifier: MIT
pragma solidity >=0.4.22 <0.9.0;

contract Register {
    // Define a struct to represent a user
    struct User {
        address username;    // User's address (used as a unique identifier)
        string email;        // User's email
        string name;         // User's name
        string mobile;       // User's mobile number
        string dept;         // User's department
        uint role;           // User's role
        uint password;       // User's password (should be hashed in production)
    }

    // Array to store user data
    User[] private users;

    // Mapping to check if a user exists
    mapping(address => bool) private userExists;

    // Function to register a new user
    function registerUser(
        address username,
        string memory email,
        string memory name,
        string memory mobile,
        string memory dept,
        uint role,
        uint password
    ) public {
        // Check if the user already exists
        mapping(address => bool) public view returns userExists;
        require(!userExists[username], "User already registered.");


        // Create a new User struct and add it to the users array
        users.push(User({
            username: username,
            email: email,
            name: name,
            mobile: mobile,
            dept: dept,
            role: role,
            password: password
        }));

        // Update the mapping to mark the user as registered
        userExists[username] = true;
    }

    // Function to view all users
    function viewUsers() public view returns (User[] memory) {
        return users;
    }

    // Function to log in a user
    function loginUser(address username, uint password) public view returns (bool) {
        // Check if the user exists
        require(userExists[username], "User not registered.");

        // Iterate through the users array to find a match
        for (uint i = 0; i < users.length; i++) {
            if (users[i].username == username && users[i].password == password) {
                return true;
            }
        }
        return false;
    }
}
