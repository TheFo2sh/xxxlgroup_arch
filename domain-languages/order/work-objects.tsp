// m1spec-artifact: workObjects 0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195
import "../../m1spec/main.tsp";

using M1Spec;

/** The work objects of the domain language "Order", as TypeSpec models. */
const workObjects: WorkObjectSchema = #{
  language: "0a82f4dc-d0f6-4fa7-a230-2c57ec9e6195",
  languageName: "Order",
};

/** A customer commitment to purchase goods that can be canceled, closed, and viewed by its status. */
@workObject("21e58e27-7cc8-4d43-ada6-1438017373f6")
@icon("/iconify/mdi/clipboard-list-outline.svg")
model Order {
  orderNumber: string;
  customerReference?: string;
  lines: OrderLine[];
  shippingAddress: OrderAddress;
  totalAmount: decimal;
  currency: string;
  status: OrderStatus;
  placedAt: utcDateTime;
}

/** A product variant, quantity, and agreed unit price that forms part of an Order. */
@workObject("0c44acd4-9f0f-4f7a-8054-df208f558e96")
@icon("/iconify/mdi/package-variant-closed.svg")
model OrderLine {
  productReference: string;
  variantReference: string;
  productTitle: string;
  sku?: string;
  quantity: int32;
  unitPrice: decimal;
}

/** The shipping destination supplied for an Order. */
@workObject("537e4f2e-16bd-4f82-a804-3d71923fa230")
@icon("/iconify/mdi/map-marker-outline.svg")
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

enum OrderCancellationReason {
  RequestedByCustomer: "requested_by_customer",
  PaymentFailed: "payment_failed",
  OutOfStock: "out_of_stock",
  Other: "other",
}
