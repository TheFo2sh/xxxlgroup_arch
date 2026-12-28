// m1spec-artifact: policy ef54d35d-1a3f-4285-846f-853bd4c251db/5bc0d3e6-e959-47ea-aa97-844a231547c3
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Pay back requested refunds". */
const policy: PolicyRules = #{
  id: "5bc0d3e6-e959-47ea-aa97-844a231547c3",
  name: "Pay back requested refunds",
  language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
  languageName: "Payment",
  reactions: #[
    #{
      event: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
      rules: #[
        #{
          id: "9522ef3b-27d2-4a59-99e9-063845aa663d",
          command: "9a8468d1-9b9b-48dd-a4fe-c6d396666a36",
          commandName: "RefundCharge",
        },
      ],
    },
  ],
};
