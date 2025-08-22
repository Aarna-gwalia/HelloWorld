HelloWorld Move Module

A simple Move module that demonstrates how to define and interact with a basic on-chain resource — a greeting message.

🛠 Module Overview

This module defines a Greeting resource that stores a single greeting message ("Hello, World!"). It provides functionality to:

Initialize the greeting resource for a signer (on-chain account)

Retrieve the stored greeting message

📁 Module Structure
module MyModule::HelloWorld {
    struct Greeting {
        message: vector<u8>
    }

    public entry fun initialize(account: &signer) { ... }

    public fun get_greeting(account_address: address): vector<u8> { ... }
}

🚀 Functions
🔹 initialize(account: &signer)

Stores the "Hello, World!" message in the signer's account.

Can only be called once per account (will abort if the resource already exists).

🔹 get_greeting(account_address: address): vector<u8>

View-only function.

Returns the greeting message stored at the specified address.

📦 How to Use (Move CLI)

Publish the module

move publish


Call initialize

move run --function MyModule::HelloWorld::initialize --signer 0x4ac


Call get_greeting

move view --function MyModule::HelloWorld::get_greeting --arg 0xYourAddress


Replace 0xYourAddress with your actual signer address.

🧪 Sample Output
Hello, World!

📚 Requirements

Move CLI

A configured local Move environment

📄 License

This project is open source and available under the MIT License
.
