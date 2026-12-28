// m1spec-artifact: systemColumn ab4e4d67-c85b-41c4-946d-78cc67e38883
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "PaymentService", story by story. */
const system: SystemColumns = #{
  id: "ab4e4d67-c85b-41c4-946d-78cc67e38883",
  name: "PaymentService",
  stories: #[
    #{
      story: "b3319627-bb61-48e0-be79-93f6144c2da2",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          name: "CancelPayment",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "14acfab0-aa76-431f-a754-c276b43cd742",
          name: "RefundPayment",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          name: "RecordRefund",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "a85a0a66-0956-4dbc-b37e-8fcae7f6660c",
          name: "Get Payment Status for Order",
        },
      ],
      policies: #[
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "d87b7b37-f97d-4c7d-82fe-99fffba3c596",
          name: "Cancel or refund payment for canceled orders",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "f36df989-a604-4f81-85ef-dd825b8f9f7f",
          name: "Record refund results",
        },
      ],
      events: #[
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
          name: "PaymentCanceled",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
          name: "RefundRequested",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "2249075a-6f33-42db-b409-b08f23842faf",
          name: "RefundSucceeded",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "a56fc404-1b75-4551-a56a-84cf28910d42",
          name: "RefundFailed",
        },
      ],
    },
  ],
};
