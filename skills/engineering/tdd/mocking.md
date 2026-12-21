# When to Mock

Match the mocking strategy to the dependency category from [../codebase-design/DEEPENING.md](../codebase-design/DEEPENING.md):

| Dependency category | Examples | Test strategy |
| --- | --- | --- |
| **In-process** | Pure logic, in-memory state, internal modules | **Do not mock.** Test directly through the module's interface. |
| **Local-substitutable** | Postgres (PGLite / test DB), filesystem (temp dir) | **Prefer a real local stand-in** over mocks so query/IO semantics stay real. |
| **Remote but owned (Ports & Adapters)** | Internal microservices, queues, internal APIs | Define a port at the seam; inject an **in-memory adapter** in tests and HTTP/gRPC in prod. |
| **True external (Mock)** | Stripe, Twilio, third-party SaaS APIs, system clock/RNG | Inject the external dependency through a port and **mock at the seam only**. |

Never mock your own internal collaborators, helper classes, or anything you control in-process.

## Preventing mock drift

A mock that invents responses or always succeeds creates false confidence. Keep boundary mocks honest:

- **Anchor to an independent source of truth:** base mock payloads, status codes, and error types on recorded responses, official docs, generated types, or contract tests.
- **Mirror real constraints:** encode refusal, validation, timeout, cancellation (`AbortSignal` / `context.Context`), and permission checks — test both **allow** and **deny** paths.
- **Verify against a real failure:** if reverting the production fix still leaves the test green, the mock is masking the bug.

## Designing for mockability

At true external seams, design interfaces that are easy to substitute:

### 1. Accept dependencies via dependency injection

Pass external dependencies in rather than constructing them inside the module:

```typescript
// Easy to substitute
function processPayment(order: Order, paymentClient: PaymentClient) {
  return paymentClient.charge(order.total);
}

// Hard to substitute
function processPayment(order: Order) {
  const client = new StripeClient(process.env.STRIPE_KEY);
  return client.charge(order.total);
}
```

### 2. Prefer SDK-style interfaces over generic fetchers

Expose specific operations instead of one generic function that forces conditional branching inside every mock:

```typescript
// GOOD: Each operation is independently substitutable and typed
const api = {
  getUser: (id: string) => fetch(`/users/${id}`),
  getOrders: (userId: string) => fetch(`/users/${userId}/orders`),
  createOrder: (data: CreateOrderInput) =>
    fetch("/orders", { method: "POST", body: JSON.stringify(data) }),
};

// BAD: Mocking requires URL/method switching inside the mock
const api = {
  fetch: (endpoint: string, options?: RequestInit) => fetch(endpoint, options),
};
```

SDK-style seam interfaces give you:

- One specific response/error shape per operation
- No branching logic hidden in test setup
- Clear visibility into which external operations a test exercises
- End-to-end type safety across the seam
