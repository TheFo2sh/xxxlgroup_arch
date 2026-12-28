// m1spec-artifact: policy ef54d35d-1a3f-4285-846f-853bd4c251db/f36df989-a604-4f81-85ef-dd825b8f9f7f
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Record refund results". */
const policy: PolicyRules = #{
  id: "f36df989-a604-4f81-85ef-dd825b8f9f7f",
  name: "Record refund results",
  language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
  languageName: "Payment",
  reactions: #[
    #{
      event: "c2a7ba82-9886-45cb-b944-32f2d2b5417d",
      rules: #[
        #{
          id: "74a1a1eb-9512-4f20-93e4-320faad61649",
          command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          commandName: "RecordRefund",
        },
      ],
    },
    #{
      event: "f5f255f5-16a1-4953-8b8f-52403fff4830",
      rules: #[
        #{
          id: "6575cf0a-65cf-4a9d-98ca-ca9d07a2c2cf",
          command: "81859837-4af9-4862-b1f7-3aabdd55d31a",
          commandName: "RecordRefund",
        },
      ],
    },
  ],
};
