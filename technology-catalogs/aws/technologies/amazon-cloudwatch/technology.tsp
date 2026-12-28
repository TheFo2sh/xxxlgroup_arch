// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/98fabbcc-99e9-4c52-bd98-3aa286947d09
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon CloudWatch" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "98fabbcc-99e9-4c52-bd98-3aa286947d09",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "Amazon CloudWatch",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/cloudwatch/",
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
