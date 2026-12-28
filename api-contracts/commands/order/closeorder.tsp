// m1spec-artifact: command 0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195/7287d10b-5ccc-4ba9-8ad7-101cc6dfdfe5
import "../../../m1spec/main.tsp";

using M1Spec;

/** The contract of the command "CloseOrder" of the domain language "Order". */
const command: CommandContract = #{
  id: "7287d10b-5ccc-4ba9-8ad7-101cc6dfdfe5",
  name: "CloseOrder",
  language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
  languageName: "Order",
  rest: #{
    enabled: false,
    method: "POST",
    url: "",
  },
};

model input {
  orderReference: string;
}

model computed {}

model output {
  order: Order;
}

model `context` {}

model Order {
  orderNumber: string;
  customerReference?: string;
  lines: OrderLine[];
  shippingAddress: OrderAddress;
  totalAmount: int64;
  currency: string;
  status: OrderStatus;
  placedAt: utcDateTime;
}

model OrderLine {
  productReference: string;
  variantReference: string;
  productTitle: string;
  sku?: string;
  quantity: int32;
  unitPrice: int64;
}

model OrderAddress {
  recipient: string;
  addressLine1: string;
  addressLine2?: string;
  city: string;
  region?: string;
  postalCode?: string;
  country: string;
}

enum OrderStatus {
  Open: "open",
  Canceled: "canceled",
  Closed: "closed",
}
