// m1spec-artifact: systemColumn 84b778d9-6610-4e8f-9f90-00fea5531fe4
import "../../m1spec/main.tsp";

using M1Spec;

/** What sits in the column of the system "FulfillmentService", story by story. */
const system: SystemColumns = #{
  id: "84b778d9-6610-4e8f-9f90-00fea5531fe4",
  name: "FulfillmentService",
  stories: #[
    #{
      story: "b3319627-bb61-48e0-be79-93f6144c2da2",
      storyName: "Cancel an order",
      commands: #[
        #{
          language: "cab8a495-84eb-4078-8630-da83ec7e2644",
          id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
          name: "CancelFulfillment",
        },
      ],
      policies: #[
        #{
          language: "cab8a495-84eb-4078-8630-da83ec7e2644",
          id: "2e6e6232-291d-4e87-a2ab-f7f64e452852",
          name: "Cancel fulfillment for canceled orders",
        },
      ],
      events: #[
        #{
          language: "cab8a495-84eb-4078-8630-da83ec7e2644",
          id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
          name: "FulfillmentCanceled",
        },
      ],
    },
  ],
};
