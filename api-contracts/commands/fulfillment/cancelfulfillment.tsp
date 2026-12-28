// m1spec-artifact: command cab8a495-84eb-4078-8630-da83ec7e2644/653488cb-417e-4efc-b2f4-4cb6f3fbb769
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CancelFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "653488cb-417e-4efc-b2f4-4cb6f3fbb769",
  name: "CancelFulfillment",
  language: "cab8a495-84eb-4078-8630-da83ec7e2644",
  languageName: "Fulfillment",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  fulfillmentReference: string;
  reason: FulfillmentCancellationReason;
}

model computed {}

model output {
  fulfillment: Fulfillment;
}

model `context` {}

enum FulfillmentCancellationReason {
  OrderCanceled: "order_canceled",
  UnableToFulfill: "unable_to_fulfill",
  Other: "other",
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
