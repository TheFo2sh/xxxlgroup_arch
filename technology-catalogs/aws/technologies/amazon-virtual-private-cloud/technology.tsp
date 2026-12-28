// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/94b2fe16-deba-4a5c-a599-9475522dbaef
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Virtual Private Cloud" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "94b2fe16-deba-4a5c-a599-9475522dbaef",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "Amazon Virtual Private Cloud",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/vpc/",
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
