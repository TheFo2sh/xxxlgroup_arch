// m1spec-artifact: technologyCatalog 1ed502ec-9d79-4a35-9dec-65aa220b233b
import "../../m1spec/main.tsp";

using M1Spec;

/** The technology catalog "AWS": its technologies are the files of technologies/ beside this one. */
const catalog: TechnologyCatalog = #{
  id: "1ed502ec-9d79-4a35-9dec-65aa220b233b",
  name: "AWS",
  packageManagers: #[
    "nuget",
    "npm",
    "pip",
    "maven",
    "go",
    "terraform",
    "other",
    "cargo",
    "rubyGems",
    "composer",
    "pulumi",
    "restApi",
  ],
};
