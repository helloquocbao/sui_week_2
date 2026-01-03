module sui_week_2::counter;

public struct Counter has key {
    id: UID,
    value: u64,
}

entry fun createCounter(ctx: &mut TxContext) {
    let counter = Counter {
        id: object::new(ctx),
        value: 0,
    };

    transfer::transfer(counter, tx_context::sender(ctx));
}

entry fun increment(counter: &mut Counter) {
    counter.value = counter.value+1
}

entry fun decrement(counter: &mut Counter) {
    if (counter.value < 1) {
        counter.value = 0
    } else {
        counter.value = counter.value-1
    }
}
