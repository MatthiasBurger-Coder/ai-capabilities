import tsParser from "@typescript-eslint/parser";

export default [{
  files: ["**/*.{js,mjs,cjs,ts,mts,cts,jsx,tsx}"],
  languageOptions: { parser: tsParser, parserOptions: { ecmaFeatures: { jsx: true } } },
  rules: {
    "no-console": "error",
    "no-empty": ["error", { allowEmptyCatch: false }],
    complexity: ["error", 10],
    "max-depth": ["error", 4]
  }
}];
