// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/7c8cbc0e-192c-4694-9c61-b7984d8eadad
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Elastic Container Registry" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "7c8cbc0e-192c-4694-9c61-b7984d8eadad",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "Amazon Elastic Container Registry",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/ecr/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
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
