// m1spec-artifact: policy a61d6e4b-2399-4899-ab7b-d544dcdd8b61/b2d6f1a2-bed8-46cc-8203-9fba1972acd9
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Release reservations for canceled orders". */
const policy: PolicyRules = #{
  id: "b2d6f1a2-bed8-46cc-8203-9fba1972acd9",
  name: "Release reservations for canceled orders",
  language: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
  languageName: "Inventory",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "d1309723-8985-4ac8-b22c-fc6287199e4e",
          command: "93d9093e-6b77-4427-8791-b8ca8ebb2526",
          commandName: "ReleaseStockReservation",
        },
      ],
    },
  ],
};
