// m1spec-artifact: command cab8a495-84eb-4078-8630-da83ec7e2644/692a904b-b456-40ad-8461-70ce747a5ff6
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CreateFulfillment" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "692a904b-b456-40ad-8461-70ce747a5ff6",
  name: "CreateFulfillment",
  language: "cab8a495-84eb-4078-8630-da83ec7e2644",
  languageName: "Fulfillment",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  orderReference: string;
  lines: FulfillmentLine[];
}

model computed {}

model output {
  fulfillment: Fulfillment;
}

model `context` {}

model FulfillmentLine {
  orderLineReference: string;
  quantity: int32;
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

enum FulfillmentStatus {
  Preparing: "preparing",
  Shipped: "shipped",
  Delivered: "delivered",
  Canceled: "canceled",
}
