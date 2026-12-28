// m1spec-artifact: systemColumn b938331f-d389-4bcc-9eb0-db49d6c32942
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "OrderManagementService", story by story. */
const system: SystemColumns = #{
  id: "b938331f-d389-4bcc-9eb0-db49d6c32942",
  name: "OrderManagementService",
  stories: #[
    #{
      story: "b3319627-bb61-48e0-be79-93f6144c2da2",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
          id: "3f82318c-9140-4fea-ac41-21290be41c1f",
          name: "CancelOrder",
        },
        #{
          language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
          id: "6720db30-8bc4-4766-9708-ef26f3fdb697",
          name: "ViewCustomerOrders",
        },
      ],
      policies: #[],
      events: #[
        #{
          language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
          id: "b878a293-09ad-4892-a819-8e629edfb07c",
          name: "OrderCanceled",
        },
        #{
          language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
          id: "4cbc1bbf-b0fb-41bc-9723-a9af1da64618",
          name: "OrderPlaced",
        },
        #{
          language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
          id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
          name: "OrderClosed",
        },
      ],
    },
  ],
};
