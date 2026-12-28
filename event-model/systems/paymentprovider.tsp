// m1spec-artifact: systemColumn 1343d57f-c51f-4e91-8dd9-fc687cc85f4d
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "PaymentProvider", story by story. */
const system: SystemColumns = #{
  id: "1343d57f-c51f-4e91-8dd9-fc687cc85f4d",
  name: "PaymentProvider",
  stories: #[
    #{
      story: "b3319627-bb61-48e0-be79-93f6144c2da2",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
          name: "VoidAuthorization",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
          name: "RefundCharge",
        },
      ],
      policies: #[
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "a2a758e9-a877-47b9-9e04-7b3c44dbed03",
          name: "Void canceled authorizations",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "5bc0d3e6-e959-47ea-aa97-844a231547c3",
          name: "Pay back requested refunds",
        },
      ],
      events: #[
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "0fd9ffe9-83bc-41c7-b386-ff919ce9781f",
          name: "AuthorizationVoided",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
          name: "ChargeRefunded",
        },
        #{
          language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
          id: "f5f255f5-16a1-4953-8b8f-52403fff4830",
          name: "RefundDeclined",
        },
      ],
    },
  ],
};
