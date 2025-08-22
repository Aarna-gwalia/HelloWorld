module MyModule::HelloWorld {


    /// A resource to store a simple greeting message.
    struct Greeting has key, store {
        message: vector<u8>,
    }

    /// Initializes the Greeting resource and stores a "Hello, World!" message.
    /// This function can only be called once to set up the module.
    public entry fun initialize(account: &signer) {
        let greeting_message = b"Hello, World!";
        move_to(account, Greeting { message: greeting_message });
    }

    /// Retrieves and returns the stored greeting message.
    /// This is a view function, meaning it doesn't modify state.
    public fun get_greeting(account_address: address): vector<u8> acquires Greeting {
        let greeting_ref = borrow_global<Greeting>(account_address);
        return greeting_ref.message
    }
}