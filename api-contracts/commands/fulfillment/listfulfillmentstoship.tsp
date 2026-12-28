// m1spec-artifact: command cab8a495-84eb-4078-8630-da83ec7e2644/8665cca6-bead-4fee-b98e-4bdb95101c3a
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ListFulfillmentsToShip" of the domain language "Fulfillment". */
const command: CommandContract = #{
  id: "8665cca6-bead-4fee-b98e-4bdb95101c3a",
  name: "ListFulfillmentsToShip",
  language: "cab8a495-84eb-4078-8630-da83ec7e2644",
  languageName: "Fulfillment",
  rest: #{
    enabled: true,
    method: "GET",
    url: "/fulfillments/to-ship",
  },
};

model input {
  locationReference?: string;
}

model computed {}

model output {
  fulfillments: Fulfillment[];
}

model `context` {}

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
