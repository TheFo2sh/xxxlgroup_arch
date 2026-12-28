// m1spec-artifact: command a61d6e4b-2399-4899-ab7b-d544dcdd8b61/a06e94fa-d0cb-45b3-ab04-da958135e7bc
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ReceiveStock" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "a06e94fa-d0cb-45b3-ab04-da958135e7bc",
  name: "ReceiveStock",
  language: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
  languageName: "Inventory",
  rest: #{
    enabled: true,
    method: "POST",
    url: "/stock/{variantReference}/receive",
  },
};

model input {
  variantReference: string;
  locationReference: string;
  quantity: int32;
}

model computed {}

model output {
  stock: InventoryStock;
}

model `context` {}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}
