// m1spec-artifact: policy cab8a495-84eb-4078-8630-da83ec7e2644/2e6e6232-291d-4e87-a2ab-f7f64e452852
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Cancel fulfillment for canceled orders". */
const policy: PolicyRules = #{
  id: "2e6e6232-291d-4e87-a2ab-f7f64e452852",
  name: "Cancel fulfillment for canceled orders",
  language: "cab8a495-84eb-4078-8630-da83ec7e2644",
  languageName: "Fulfillment",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "1c5d01f7-d85b-4e17-93d2-de4421879bae",
          command: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
          commandName: "CancelFulfillment",
        },
      ],
    },
  ],
};
