# Good and Bad Tests

## Good Tests

**Integration-style:** test observable behavior through public interfaces, not mocks of internal parts.

```typescript
// GOOD: Tests observable behavior
test("user can checkout with valid cart", async () => {
  const cart = createCart();
  cart.add(product);
  const result = await checkout(cart, paymentMethod);
  expect(result.status).toBe("confirmed");
});
```

Characteristics:

- Tests behavior users and callers care about
- Uses public interfaces only
- Survives internal refactors
- Describes WHAT, not HOW
- Fails on the broken code for the exact target reason before the fix lands
- One logical assertion per test

## Bad Tests

### 1. Implementation-detail tests

Coupled to internal structure or verified through a side channel instead of the interface.

```typescript
// BAD: Tests internal call wiring
test("checkout calls paymentService.process", async () => {
  const mockPayment = jest.mock(paymentService);
  await checkout(cart, payment);
  expect(mockPayment.process).toHaveBeenCalledWith(cart.total);
});
```

```typescript
// BAD: Bypasses interface to verify
test("createUser saves to database", async () => {
  await createUser({ name: "Alice" });
  const row = await db.query("SELECT * FROM users WHERE name = ?", ["Alice"]);
  expect(row).toBeDefined();
});

// GOOD: Verifies through interface
test("createUser makes user retrievable", async () => {
  const user = await createUser({ name: "Alice" });
  const retrieved = await getUser(user.id);
  expect(retrieved.name).toBe("Alice");
});
```

Red flags:

- Mocking internal collaborators or testing private methods
- Asserting call counts or call order
- Test breaks when refactoring without behavior change
- Test name describes HOW rather than WHAT

### 2. Tautological tests

Expected value restates the implementation, so the test passes by construction and can never catch a bug.

```typescript
// BAD: Expected value recomputes the code's own formula
test("calculateTotal sums line items", () => {
  const items = [{ price: 10 }, { price: 5 }];
  const expected = items.reduce((sum, i) => sum + i.price, 0);
  expect(calculateTotal(items)).toBe(expected);
});

// GOOD: Expected value is an independent, known literal
test("calculateTotal sums line items", () => {
  expect(calculateTotal([{ price: 10 }, { price: 5 }])).toBe(15);
});
```

### 3. Mock drift and always-succeeding stubs

A boundary stub ignores real constraints (cancellation, deadlines, auth/permission refusal, wire error shapes), so tests stay green even when production fails.

```typescript
// BAD: Always-succeeding stub ignores AbortSignal / cancellation
const fakeGateway = {
  charge: async () => ({ id: "ch_1", status: "succeeded" }),
};

// GOOD: Stub mirrors real cancellation and refusal semantics
const fakeGateway = {
  charge: async (req, { signal }) => {
    if (signal?.aborted) throw new DOMException("Aborted", "AbortError");
    if (req.amount <= 0) throw new PaymentError("invalid_amount");
    return { id: "ch_1", status: "succeeded" };
  },
};
```

### 4. Tests worse than no test

Skip adding a permanent test (and use the closest executable check instead) when the test would:

- Mostly exercise mock setup rather than real production logic
- Depend on wall-clock timing, sleep loops, or unrelated global state
- Require broad fixture churn or heavy external infrastructure for a small change
- Be thrown away immediately after proving the fix
