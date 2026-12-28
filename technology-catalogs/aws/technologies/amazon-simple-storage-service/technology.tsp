// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/84ae8455-bbdc-4818-8a51-c940697596c6
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Simple Storage Service" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "84ae8455-bbdc-4818-8a51-c940697596c6",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "Amazon Simple Storage Service",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/s3/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
      "dataPlatform",
    ],
    platform: "aws",
    hosts: #[],
    decidedBy: "user",
  },
  usageGuides: #[
    #{
      packageManager: "terraform",
      package: "hashicorp/aws",
      file: "guides/terraform--hashicorp-aws.md",
    },
  ],
  configurations: #[],
  decisions: #[],
};
