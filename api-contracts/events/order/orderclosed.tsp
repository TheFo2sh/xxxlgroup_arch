// m1spec-artifact: event 0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195/86779b50-4b7a-4841-a2c7-d3397d2098c0
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "OrderClosed" of the domain language "Order". */
const event: EventContract = #{
  id: "86779b50-4b7a-4841-a2c7-d3397d2098c0",
  name: "OrderClosed",
  language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
  languageName: "Order",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Order.OrderClosed";
  source: string = "/orders";
  data: EventData;
}

model EventData {
  orderReference: string;
}
