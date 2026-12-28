// m1spec-artifact: policy ef54d35d-1a3f-4285-846f-853bd4c251db/a2a758e9-a877-47b9-9e04-7b3c44dbed03
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Void canceled authorizations". */
const policy: PolicyRules = #{
  id: "a2a758e9-a877-47b9-9e04-7b3c44dbed03",
  name: "Void canceled authorizations",
  language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
  languageName: "Payment",
  reactions: #[
    #{
      event: "d318b2af-31cf-40a7-a8d3-e6a914bed26b",
      rules: #[
        #{
          id: "d4367f25-d2e6-4f2a-930b-7c392c6c6d14",
          command: "87bb4d5e-855b-4889-bddf-899bfb83e87e",
          commandName: "VoidAuthorization",
        },
      ],
    },
  ],
};
