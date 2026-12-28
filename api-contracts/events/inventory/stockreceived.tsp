// m1spec-artifact: event a61d6e4b-2399-4899-ab7b-d544dcdd8b61/f3618800-f351-4487-a15e-36a3abe03fe0
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the event "StockReceived" of the domain language "Inventory". */
const event: EventContract = #{
  id: "f3618800-f351-4487-a15e-36a3abe03fe0",
  name: "StockReceived",
  language: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
  languageName: "Inventory",
  response: #{
    enabled: false,
    statusCode: 200,
    body: "{}",
  },
};

model EventEnvelope {
  specversion: string = "1.0";
  id: string;
  type: string = "Inventory.StockReceived";
  source: string = "/inventory";
  data: EventData;
}

model EventData {
  stock: InventoryStock;
  quantity: int32;
}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}
