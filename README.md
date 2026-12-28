# xxxlgroup_arch

This architecture describes products, orders, invoices, payments, inventory, and the people and systems that manage them. M1Spec maintains this repository; changes made here by hand are overwritten.

## Domain languages

- **Default XXXLgroup demo Language** covers commerce and fulfilment concepts. It has 0 commands and 7 events.
- **Fulfillment** covers preparing, shipping, and delivering items from customer orders. It has 5 commands and 4 events.
- **Inventory** covers tracking stock by product variant and location, including reservations. It has 6 commands and 5 events.
- **Payment** covers authorizing, capturing, and refunding customer payments. It has 13 commands and 14 events.

## Domain stories

- **Cancel an order** — in the Order, Fulfillment, Inventory, and Payment domain languages.

## Systems and their APIs

## Architecture (C4)

## Repository layout

- `domain-languages/` — domain language definitions.
- `domain-stories/` — domain stories.
- `event-model/` — policies and system event-model assignments.
- `api-contracts/` — command and event contracts.
- `technology-catalogs/` — technology catalogs and their technology definitions.
- `m1spec/` — M1Spec's schema and markers.
- `c4/` — C4 architecture specification.
