import type { CapacitorConfig } from "@capacitor/cli";

const config: CapacitorConfig = {
  appId: "com.smartprep.app",
  appName: "SmartPrep",
  webDir: "dist",
  server: {
    // Update this URL when you deploy your app
    url: "http://localhost:5173",
    cleartext: true,
  },
  android: {
    backgroundColor: "#ffffff",
  },
  ios: {
    contentInset: "always",
    backgroundColor: "#ffffff",
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 2000,
      launchAutoHide: true,
      backgroundColor: "#ffffff",
      androidSplashResourceName: "splash",
      androidScaleType: "CENTER_CROP",
      iosSplashStyle: "default",
    },
  },
};

export default config;
