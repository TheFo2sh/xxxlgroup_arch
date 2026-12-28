// m1spec-artifact: event ef54d35d-1a3f-4285-846f-853bd4c251db/a56fc404-1b75-4551-a56a-84cf28910d42
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundFailed" of the domain language "Payment". */
const event: EventContract = #{
  id: "a56fc404-1b75-4551-a56a-84cf28910d42",
  name: "RefundFailed",
  language: "ef54d35d-1a3f-4285-846f-853bd4c251db",
  languageName: "Payment",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Payment.RefundFailed";
  source: string = "/refunds";
  data: EventData;
}

model EventData {
  refund: Refund;
}

model Refund {
  paymentId: string;
  amount: int64;
  currency: string;
  status: RefundStatus;
  reason?: RefundReason;
}

enum RefundStatus {
  Pending: "pending",
  Succeeded: "succeeded",
  Failed: "failed",
}

enum RefundReason {
  Duplicate: "duplicate",
  Fraud: "fraud",
  RequestedByPayer: "requested_by_payer",
}
