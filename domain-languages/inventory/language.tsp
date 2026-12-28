// m1spec-artifact: domainLanguage a61d6e4b-2399-4899-ab7b-d544dcdd8b61
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Inventory". */
const domainLanguage: DomainLanguage = #{
  id: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
  name: "Inventory",
  description: "Tracking stock by product variant and location, including reservations.",
  icon: "/iconify/mdi/warehouse.svg",
  color: "#795548",
  workObjects: #[
    #{
      id: "a4406fb5-9aee-49d1-a3c4-d9bd8d10e987",
      name: "InventoryStock",
      description: "The stock quantities for a product variant at a location.",
      icon: "/iconify/mdi/package-variant.svg",
    },
    #{
      id: "48d7d33b-189d-4856-ae63-de6df67a1fc8",
      name: "StockReservation",
      description: "A quantity of a product variant at a location held for a referenced purpose and later released, consumed, or expired.",
      icon: "/iconify/mdi/package-variant-closed-check.svg",
    },
  ],
  actors: #[
    #{
      id: "1cbef8a4-4b1f-466a-91d0-821fda64926a",
      name: "InventoryManager",
      icon: "/iconify/mdi/account-hard-hat-outline.svg",
      type: "human",
    },
    #{
      id: "99a2cdbb-6c1b-4cf0-ae2f-3d6f0ac774b5",
      name: "InventoryService",
      icon: "/iconify/mdi/warehouse.svg",
      type: "internalSystem",
    },
  ],
  commands: #[
    #{
      id: "a06e94fa-d0cb-45b3-ab04-da958135e7bc",
      name: "ReceiveStock",
      icon: "/iconify/mdi/package-variant-plus.svg",
    },
    #{
      id: "c40b4bf6-fb50-4e4b-9d2d-b50564e776bc",
      name: "AdjustStock",
      icon: "/iconify/mdi/package-variant-edit.svg",
    },
    #{
      id: "51a18650-4d06-4c10-be53-a1945a2082cf",
      name: "ReserveStock",
      icon: "/iconify/mdi/package-variant-closed-check.svg",
    },
    #{
      id: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
      name: "ReleaseStockReservation",
      icon: "/iconify/mdi/package-variant-remove.svg",
    },
    #{
      id: "3b4c7ffc-ce2e-44f6-93fd-1a0025de9100",
      name: "ViewStockLevels",
      icon: "/iconify/mdi/package-variant.svg",
      readModel: true,
    },
    #{
      id: "4581b216-93ec-498b-a2e1-2f5cf7705425",
      name: "ConsumeStockReservation",
      icon: "/iconify/mdi/package-variant-closed-check.svg",
    },
  ],
  events: #[
    #{
      id: "f3618800-f351-4487-a15e-36a3abe03fe0",
      name: "StockReceived",
      icon: "/iconify/mdi/package-variant-plus.svg",
    },
    #{
      id: "0c71c5df-03ef-4286-bd7f-cd91f22312bf",
      name: "StockAdjusted",
      icon: "/iconify/mdi/package-variant-edit.svg",
    },
    #{
      id: "fcdbe63d-2966-4617-80f4-b75897c32ac5",
      name: "StockReserved",
      icon: "/iconify/mdi/package-variant-closed-check.svg",
    },
    #{
      id: "d8a4bebb-ea68-433e-a5b7-5f9cde27c97c",
      name: "StockReservationReleased",
      icon: "/iconify/mdi/package-variant-remove.svg",
    },
    #{
      id: "f4f0f9a7-3bc4-4fdd-8b1f-fe91c3adaa00",
      name: "StockReservationConsumed",
      icon: "/iconify/mdi/package-check.svg",
    },
  ],
  policies: #[
    #{
      id: "b2d6f1a2-bed8-46cc-8203-9fba1972acd9",
      name: "Release reservations for canceled orders",
      icon: "/iconify/mdi/gavel.svg",
    },
  ],
  triggers: #[],
  datastores: #[],
  template: #{
    repository: "https://github.com/TheFo2sh/OpenBusinessSpec",
    path: "DomainLanguages/Inventory",
    templateId: "Inventory",
    packageId: "M1Spec.DomainLanguages.Inventory",
    version: "0.0.4",
    commitSha: "f512b0bf73a8a623682a1460e0fb5d1f2dc48138",
    importedAt: "2026-12-28T12:20:34.311Z",
  },
};
