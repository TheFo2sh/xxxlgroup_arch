// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/eebf993f-1a7e-4c4a-8fd7-47cd40085aa2
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon EC2" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "eebf993f-1a7e-4c4a-8fd7-47cd40085aa2",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "Amazon EC2",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/ec2/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "computePlatform",
    ],
    platform: "aws",
    hosts: #[
      "system",
    ],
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
