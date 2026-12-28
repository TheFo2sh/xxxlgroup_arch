// m1spec-artifact: domainLanguage 8e2e7700-8d73-4962-8da8-5ddf6f0cb045
import "../../m1spec/main.tsp";

using M1Spec;

/** The domain language "Default XXXLgroup demo Language". */
const domainLanguage: DomainLanguage = #{
  id: "8e2e7700-8d73-4962-8da8-5ddf6f0cb045",
  name: "Default XXXLgroup demo Language",
  color: "#000000",
  workObjects: #[
    #{
      id: "0d6e1c5f-495f-405e-858e-bf0287d9d3b7",
      name: "Product",
      description: "A physical or digital item that can be bought, sold, or managed within the system",
      icon: "/iconify/mdi/package-variant.svg",
    },
    #{
      id: "b9f6b3f8-21d6-49b3-b49d-3d9fab036146",
      name: "Order",
      description: "A formal request to purchase one or more products, tracked through its lifecycle",
      icon: "/iconify/mdi/clipboard-list.svg",
    },
    #{
      id: "e6c43032-f8b0-421b-a572-9f718f4e397e",
      name: "Invoice",
      description: "A financial document issued to a customer detailing amounts owed for products or services",
      icon: "/iconify/mdi/file-document.svg",
    },
    #{
      id: "7568335b-6df6-4cf6-9588-fb96f4ceb67a",
      name: "Payment",
      description: "A monetary transaction that settles all or part of an outstanding invoice",
      icon: "/iconify/mdi/credit-card.svg",
    },
    #{
      id: "38760e43-2b7f-4002-95ad-0d44b6f3ade4",
      name: "Inventory",
      description: "The current stock levels and location of all products held by the organisation",
      icon: "/iconify/mdi/warehouse.svg",
    },
  ],
  actors: #[
    #{
      id: "ccdb77b1-fa4d-41ba-a170-ffe0122db61c",
      name: "Customer",
      description: "End user who browses, orders, and tracks purchases through the system",
      icon: "/iconify/mdi/account.svg",
      type: "human",
    },
    #{
      id: "c1a2cb9c-49dc-40e1-a146-54356140bc7b",
      name: "Administrator",
      description: "Internal user with elevated privileges to manage configuration and override business rules",
      icon: "/iconify/mdi/shield-account.svg",
      type: "human",
    },
    #{
      id: "156e990e-d0c8-4f88-a97c-f8237c3e3360",
      name: "System",
      description: "Automated process that executes scheduled tasks and reacts to domain events without human input",
      icon: "/iconify/mdi/cog.svg",
      type: "internalSystem",
    },
    #{
      id: "708c3f4e-e31b-479c-9a45-da928b5db47e",
      name: "Dynamics System",
      description: "Microsoft Dynamics CRM system that manages customer data and processes business transactions",
      icon: "/iconify/streamline-logos/microsoft-dynamics-logo-solid.svg",
      type: "internalSystem",
    },
    #{
      id: "e218c751-fdb2-45fa-a03a-010f22d5c115",
      name: "Mobile app",
      description: "A mobile application that allows customers to browse products, place orders, and track deliveries from their smartphones",
      icon: "/iconify/carbon/application-mobile.svg",
      type: "internalSystem",
    },
    #{
      id: "80f86d9c-920f-4aad-9a59-7a4af9779851",
      name: "Support Agent",
      description: "Internal staff member who assists customers and resolves issues on their behalf",
      icon: "/iconify/mdi/headset.svg",
      type: "human",
    },
    #{
      id: "a91e386b-5e1c-444b-8331-07995f2d8315",
      name: "Manager",
      description: "Business stakeholder who reviews reports, approves exceptions, and sets operational policies",
      icon: "/iconify/mdi/account-tie.svg",
      type: "human",
    },
  ],
  commands: #[],
  events: #[
    #{
      id: "67f570b7-cf74-4b7e-8ae0-cfc52699879b",
      name: "Order Placed",
      description: "A new order has been successfully submitted and is awaiting fulfilment",
      icon: "/iconify/mdi/cart-check.svg",
    },
    #{
      id: "490f1592-6840-4612-b654-fedd65a5d333",
      name: "Order Cancelled",
      description: "An existing order has been voided and no further processing will occur",
      icon: "/iconify/mdi/cart-remove.svg",
    },
    #{
      id: "06768c1b-2b67-45f8-9641-72e0b10156f1",
      name: "Payment Processed",
      description: "A financial transaction has been completed and funds have been captured",
      icon: "/iconify/mdi/cash.svg",
    },
    #{
      id: "b5601c51-6edc-4e75-b559-11ddf33356c3",
      name: "Stock Updated",
      description: "Inventory levels for one or more products have changed",
      icon: "/iconify/mdi/package-variant-closed-check.svg",
    },
    #{
      id: "7a55e699-8599-405b-bd0e-7d9a9a3bad8f",
      name: "Account Registered",
      description: "A new customer account has been created and is ready for use",
      icon: "/iconify/mdi/account-check.svg",
    },
    #{
      id: "debd4a92-fde2-4265-a401-6f35d7f8a7e2",
      name: "Request Approved",
      description: "A pending action requiring authorisation has been granted and will now proceed",
      icon: "/iconify/mdi/check-decagram.svg",
    },
    #{
      id: "a20c589b-8079-41f8-ad5f-56aa3864a620",
      name: "Refund Issued",
      description: "Funds have been returned to the customer and the associated payment has been marked as refunded",
      icon: "/iconify/mdi/cash-minus.svg",
    },
  ],
  policies: #[
    #{
      id: "6966a451-fd77-4311-9047-1b03234948be",
      name: "Order Validation Policy",
      description: "An order may only be confirmed when all requested products are in stock and payment authorisation succeeds",
      icon: "/iconify/mdi/shield-check.svg",
    },
    #{
      id: "fdbad98e-f423-43ce-a8ba-bf16abd5e6d0",
      name: "Payment Authorization Policy",
      description: "Payments above a configurable threshold require a secondary verification step before capture",
      icon: "/iconify/mdi/lock-check.svg",
    },
    #{
      id: "048f2d72-4f46-490a-9aa9-f9d4ece0bd89",
      name: "Low Stock Alert Policy",
      description: "When inventory for any product falls below its reorder threshold, a replenishment command is automatically triggered",
      icon: "/iconify/mdi/alert-circle.svg",
    },
    #{
      id: "44cb1241-321f-4fbe-82c8-99f95983958b",
      name: "Refund Eligibility Policy",
      description: "Refunds may only be issued within 30 days of the original payment and only for orders that have been fully delivered",
      icon: "/iconify/mdi/cash-refund.svg",
    },
    #{
      id: "fc954a00-162b-44fe-98b9-f0682bd7f68c",
      name: "Discount Application Policy",
      description: "Promotional discounts are applied automatically when a customer's basket meets the qualifying criteria defined in the active campaign",
      icon: "/iconify/mdi/tag-multiple.svg",
    },
  ],
  triggers: #[
    #{
      id: "d7c0371c-cee8-4c42-ad97-09a91d10f883",
      name: "TimeTrigger",
      icon: "/iconify/mdi/clock-outline.svg",
    },
  ],
  datastores: #[],
};
