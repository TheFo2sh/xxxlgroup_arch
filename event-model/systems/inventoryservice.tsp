// m1spec-artifact: systemColumn 99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "InventoryService", story by story. */
const system: SystemColumns = #{
  id: "99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5",
  name: "InventoryService",
  stories: #[
    #{
      story: "b3319627-bb61-48e0-be79-93f6144c2da2",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
          id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          name: "ReleaseStockReservation",
        },
      ],
      policies: #[
        #{
          language: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
          id: "b2d6f1a2-bed8-46cc-8203-9fba1972acd9",
          name: "Release reservations for canceled orders",
        },
      ],
      events: #[
        #{
          language: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
          id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
          name: "StockReservationReleased",
        },
      ],
    },
  ],
};
