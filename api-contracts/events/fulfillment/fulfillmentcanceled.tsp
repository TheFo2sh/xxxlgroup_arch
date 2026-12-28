// m1spec-artifact: event cab8a495-84eb-4078-8630-da83ec7e2644/c9f2915d-f340-4e0c-9e63-731bdae7c6fb
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "FulfillmentCanceled" of the domain language "Fulfillment". */
const event: EventContract = #{
  id: "c9f2915d-f340-4e0c-9e63-731bdae7c6fb",
  name: "FulfillmentCanceled",
  language: "cab8a495-84eb-4078-8630-da83ec7e2644",
  languageName: "Fulfillment",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Fulfillment.FulfillmentCanceled";
  source: string = "/fulfillments";
  data: EventData;
}

model EventData {
  fulfillment: Fulfillment;
  reason: FulfillmentCancellationReason;
}

model Fulfillment {
  orderReference: string;
  lines: FulfillmentLine[];
  status: FulfillmentStatus;
  carrier?: string;
  trackingNumber?: string;
  shippedAt?: utcDateTime;
  deliveredAt?: utcDateTime;
}

enum FulfillmentCancellationReason {
  OrderCanceled: "order_canceled",
  UnableToFulfill: "unable_to_fulfill",
  Other: "other",
}

model FulfillmentLine {
  orderLineReference: string;
  quantity: int32;
}

enum FulfillmentStatus {
  Preparing: "preparing",
  Shipped: "shipped",
  Delivered: "delivered",
  Canceled: "canceled",
}
