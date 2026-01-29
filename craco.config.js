const path = require("path");
const CracoLessPlugin = require("craco-less");
const { theme } = require("antd/lib");
const { convertLegacyToken } = require("@ant-design/compatible/lib");

const { defaultAlgorithm, defaultSeed } = theme;

const mapToken = defaultAlgorithm(defaultSeed);
const v4Token = convertLegacyToken(mapToken);

module.exports = {
  webpack: {
    alias: {
      "~": path.resolve(__dirname, "src/"),
    },
  },
  plugins: [
    {
      plugin: CracoLessPlugin,
      options: {
        lessLoaderOptions: {
          lessOptions: {
            javascriptEnabled: true,
            // modifyVars: v4Token,
          },
        },
      },
    },
  ],
};
