// m1spec-artifact: policy ef54d35d-1a3f-4285-846f-853bd4c251db/d87b7b37-f97d-4c7d-82fe-99fffba3c596
import "../../../m1spec/main.tsp";

using M1Spec;

/** The decision rules of the policy "Cancel or refund payment for canceled orders". */
const policy: PolicyRules = #{
  id: "d87b7b37-f97d-4c7d-82fe-99fffba3c596",
  name: "Cancel or refund payment for canceled orders",
  language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
  languageName: "Payment",
  reactions: #[
    #{
      event: "b878a293-09ad-4892-a819-8e629edfb07c",
      rules: #[
        #{
          id: "0977e2e1-3ff1-4081-9b8c-a72f7556f579",
          condition: #{
            field: "payment.status",
            operator: "eq",
            value: "pending",
          },
          command: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          commandName: "CancelPayment",
        },
        #{
          id: "a9ec76c9-e2cc-447e-bbd2-d8010504fab7",
          condition: #{
            field: "payment.status",
            operator: "eq",
            value: "authorized",
          },
          command: "80a18fd4-96c5-478f-a61c-fd64ea24fb32",
          commandName: "CancelPayment",
        },
        #{
          id: "dd572e92-5c74-4634-a8d6-b9b7b4f8af15",
          condition: #{
            field: "payment.status",
            operator: "eq",
            value: "captured",
          },
          command: "14acfab0-aa76-431f-a754-c276b43cd742",
          commandName: "RefundPayment",
        },
      ],
    },
  ],
};
