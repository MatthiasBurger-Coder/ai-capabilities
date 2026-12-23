const paths = {
  domain: "^src/domain/",
  inner: "^src/(application|port)/",
  adapter: "^src/adapter/"
};
module.exports = {
  forbidden: [
    { name: "ARCH-01", severity: "error", from: { path: paths.domain },
      to: { path: "^(src/(application|port|adapter)/|(node:)?(fs|net)(/|$))" } },
    { name: "ARCH-02", severity: "error", from: { path: paths.inner },
      to: { path: paths.adapter } },
    { name: "DEP-02", severity: "error", from: { pathNot: paths.adapter },
      to: { dependencyTypes: ["npm", "npm-optional", "npm-peer", "npm-dev"],
            dependencyTypesNot: ["type-only"] } }
  ]
};
