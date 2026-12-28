// m1spec-artifact: event ef54d35d-1a3f-4285-846f-853bd4c251db/aed10c8f-f3e2-47b3-bf06-8b19b683fb83
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "RefundRequested" of the domain language "Payment". */
const event: EventContract = #{
  id: "aed10c8f-f3e2-47b3-bf06-8b19b683fb83",
  name: "RefundRequested",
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
  type: string = "Payment.RefundRequested";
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
