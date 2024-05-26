module.exports = {
    chainWebpack: (config) => {
      config.resolve.alias()
        .set('@assets', 'assets') // Alias for assets folder
        .end();
    },
  };
  