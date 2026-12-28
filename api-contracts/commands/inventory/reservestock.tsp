// m1spec-artifact: command a61d6e4b-2399-4899-ab7b-d544dcdd8b61/51a18650-4d06-4c10-be53-a1945a2082cf
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "ReserveStock" of the domain language "Inventory". */
const command: CommandContract = #{
  id: "51a18650-4d06-4c10-be53-a1945a2082cf",
  name: "ReserveStock",
  language: "a61d6e4b-2399-4899-ab7b-d544dcdd8b61",
  languageName: "Inventory",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  variantReference: string;
  locationReference: string;
  reference: string;
  quantity: int32;
  expiresAt?: utcDateTime;
}

model computed {}

model output {
  reservation: StockReservation;
  stock: InventoryStock;
}

model `context` {}

model StockReservation {
  variantReference: string;
  locationReference: string;
  reference: string;
  quantity: int32;
  status: ReservationStatus;
  expiresAt?: utcDateTime;
}

model InventoryStock {
  variantReference: string;
  locationReference: string;
  onHandQuantity: int32;
  reservedQuantity: int32;
  availableQuantity: int32;
}

enum ReservationStatus {
  Active: "active",
  Released: "released",
  Expired: "expired",
  Consumed: "consumed",
}
