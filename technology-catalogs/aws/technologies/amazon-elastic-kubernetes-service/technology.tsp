// m1spec-artifact: technology 1ed502ec-9d79-4a35-9dec-65aa220b233b/1318098a-8843-484c-91df-baf3b2f86325
import "../../../../m1spec/main.tsp";

using M1Spec;

/** The technology "Amazon Elastic Kubernetes Service" of the catalog "AWS": its texts are the files beside this one. */
const technology: Technology = #{
  id: "1318098a-8843-484c-91df-baf3b2f86325",
  catalog: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  catalogName: "AWS",
  name: "Amazon Elastic Kubernetes Service",
  description: "description.md",
  vendor: "Amazon Web Services",
  url: "https://aws.amazon.com/eks/",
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
