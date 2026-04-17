/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ["./app/**/*.{js,jsx,ts,tsx}", "./src/**/*.{js,jsx,ts,tsx}"],
  presets: [require("nativewind/preset")],
  theme: {
    extend: {
      colors: {
        primary: { DEFAULT: "#22c55e", dark: "#16a34a", light: "#4ade80" },
        surface: { DEFAULT: "#0f172a", card: "#1e293b", elevated: "#334155" },
      },
    },
  },
  plugins: [],
};
