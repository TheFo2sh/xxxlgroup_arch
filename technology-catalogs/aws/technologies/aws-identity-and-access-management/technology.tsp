// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/f3ea65c1-8978-4039-a5a8-871c5f451ded
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "AWS Identity and Access Management" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "f3ea65c1-8978-4039-a5a8-871c5f451ded",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "AWS Identity and Access Management",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/iam/",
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
