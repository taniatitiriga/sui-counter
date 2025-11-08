module counter::counter;

use sui::event;
use sui::clock;

public struct Counter has key {
    id: UID,
    owner: address,
    count_value: u64,
    creation_timestamp: u64
}

public struct CounterCreated has copy, drop {
    counter_id: ID,
    owner: address
}

public struct CounterIncremented has copy, drop {
    incrementor: address,
    count_value: u64
}


const EUnsignedLimitReached: u64 = 1;


public fun create_counter(ctx: &mut TxContext, clock: &clock::Clock) {
    let creation_timestamp = clock::timestamp_ms(clock); // get creation timestamp using clock module
    let owner = ctx.sender(); // address who sent transaction to blockchain

    let counter = Counter {
        id: object::new(ctx),
        owner,
        count_value: 0,
        creation_timestamp
    };

    // emit event
    let counter_id = object::id(&counter);
    sui::transfer::transfer(counter, owner);

    event::emit(CounterCreated {
        counter_id,
        owner,
    });
}

public fun increment(counter: &mut Counter, ctx: &mut TxContext){
    assert!(counter.count_value + 1 > counter.count_value, EUnsignedLimitReached); // such that counter doesn't overflow u64 and restart

    counter.count_value = counter.count_value + 1; // increment

    //emit event
    event::emit(CounterIncremented {
        incrementor: ctx.sender(),
        count_value: counter.count_value,
    });
}


public fun get_value(counter: &Counter): u64 {
    counter.count_value
}

public fun get_owner(counter: &Counter): address {
    counter.owner
}

public fun get_creation_timestamp(counter: &Counter): u64 {
    counter.creation_timestamp
}

public fun is_owner(counter: &Counter, addr: address): bool {
    counter.owner == addr
}
