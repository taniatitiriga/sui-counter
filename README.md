# Find it
Contract deployed at `0x41d274a6541ab7aa061c3199d0fd4eaeb4148007e55e48e34b002c8ee6e18ef0` on Sui testnet.

# Do it yourself

Clone it:
```
git clone https://github.com/taniatitiriga/sui-counter.git
cd sui-counter
```

Build it:
```
sui move build
```

Check your setup (assuming local Sui client has been configured):
```
sui client active-address
sui client active-env
sui client balance
```

Publish the counter:
```
sui client publish
```

# Understand it

This contract is used to **create** a counter. A counter does what a counter should do: it counts: 1, 2, 3, ... .

You can **increment** the number, but only as much as `u64` lets you - which is pretty high.

That's it.
