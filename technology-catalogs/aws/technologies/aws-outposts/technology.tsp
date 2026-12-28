// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/33b3a57f-cfa8-444d-a350-d6423684e43c
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "AWS Outposts" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "33b3a57f-cfa8-444d-a350-d6423684e43c",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "AWS Outposts",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/outposts/",
  icon: "https://registry.terraform.io/images/providers/aws.png",
  classification: #{
    types: #[
      "managedService",
      "computePlatform",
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
