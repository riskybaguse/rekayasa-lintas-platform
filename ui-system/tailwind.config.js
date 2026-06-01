/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        // Design Tokens untuk Status Sensor
        tech: {
          primary: '#8b5cf6 ',
          warning: '#F0E68C', 
          danger: '#ef4444', 
          bg: '#f8fafc', 
        }
      },
      spacing: {
        'safe-area': '1.25rem', // Padding standar untuk kenyamanan mobile
      }
    },
  },
  plugins: [],
}