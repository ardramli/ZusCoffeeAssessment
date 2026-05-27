# ZusCoffeeAssessment

A SwiftUI browsing and cart experience for the Zus Coffee iOS developer assessment.

## Setup

1. Open `ZusCoffeeAssessment.xcodeproj` in Xcode
2. Select an iOS 16+ simulator (e.g., iPhone 16)
3. Build and run (⌘R)

No API keys or additional setup required.

## API

**Data source:** [DummyJSON](https://dummyjson.com/products) — returns products with categories, prices, stock levels, and images. No authentication required.

**Checkout:** Simulated with a 1.5-second delay and ~10% random error rate. No real order is placed.

If DummyJSON is down, the app surfaces the error with a retry button.

## Architecture

MVVM with lightweight Domain-Driven Design (DDD):

- **Domain layer** — `MenuItem`, `CartItem`, and `Cart` (aggregate root). Business rules like "can't add out-of-stock items" and "decrement to zero removes" live here, not in ViewModels.
- **Data layer** — `ProductDTO` (matches API shape) and `MenuService` (URLSession). DTOs are mapped to domain models in the use case, keeping the API contract isolated from the rest of the app.
- **Use cases** — `FetchMenuUseCase` (fetch + map + group) and `PlaceOrderUseCase` (simulated checkout). Each has one `execute()` method.
- **Presentation** — `MenuViewModel` (loading state), `CartViewModel` (checkout state), and `CartStore` (shared cart state via `environmentObject`).
- **Views** — Pure SwiftUI. No business logic.

### Navigation

Cart is presented as a `.sheet` from the menu screen. This preserves the user's scroll position in the menu and mirrors the overlay pattern used in F&B apps like Grab and Starbucks. A sheet also makes it clear the cart is a transient step, not a separate destination.

## Design Questions

### 1. State Management

UI state is split across three `ObservableObject`s. `MenuViewModel` owns loading/error state for the menu fetch. `CartStore` owns cart items as the single source of truth, wrapping a `Cart` aggregate that enforces business rules (e.g., can't add out-of-stock items, decrement-to-zero removes). `CartViewModel` owns checkout-specific state. This separation means menu loading failures don't affect cart state, and cart mutations are validated in the domain layer before reaching the UI.

### 2. API Contract

I would push for a dedicated `menu` endpoint that returns items pre-grouped by category with an explicit `available: Bool` field and `price` as integer cents (not a float). DummyJSON returns `stock` as an integer and `price` as a `Double` — in production, deriving availability from stock count and using floating-point for money are both sources of subtle bugs.

### 3. App Lifecycle Handling

Cart state is persisted to `UserDefaults` as JSON on every mutation via a `didSet` observer on the `Cart` struct inside `CartStore`. On init, `CartStore` reads from the same key and reconstructs the cart. This survives backgrounding, scene destruction, and force quit. Corner cut: writes are synchronous and unbatched — acceptable for a small cart, but production would debounce to avoid unnecessary I/O on rapid taps.

### 4. What I'd Do Differently With More Time

I would add unit tests for the `Cart` aggregate — specifically testing invariants like can't-add-out-of-stock, decrement-to-zero-removes, and total calculation accuracy with `Decimal`. The domain layer is pure logic with no UI or network dependencies, making it trivially testable, and this is where bugs would have the most direct user impact (wrong totals, phantom items).

### 5. Production Gap

No network error recovery beyond a manual retry button. A production app needs reachability monitoring, automatic retry with exponential backoff, and ideally optimistic UI updates for cart operations so the experience doesn't stall on flaky connections. The current implementation also lacks request cancellation — if the user navigates away mid-fetch, the task continues unnecessarily.

## What I'd Test

If tests were in scope, I'd prioritize:

- **Cart aggregate:** Add/increment/decrement/remove logic, out-of-stock guard, total calculation, persistence round-trip
- **FetchMenuUseCase:** DTO-to-domain mapping, category grouping and sorting, error propagation
- **CartViewModel:** Checkout state transitions (idle → processing → success/error)
