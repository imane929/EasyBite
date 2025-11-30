/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {        
        primary: '#F59E0B',   // amber
        accent: '#F97316',    // orange
        brand: '#7C2D12',     // deep warm brown / restaurant accent
        background: '#FFF7ED',// soft beige
        card: '#FEF3E2'       // light card bg
      },
      fontFamily: {
        sans: ['Inter', 'ui-sans-serif', 'system-ui'],
        display: ['"Playfair Display"', 'serif'],
      },
      boxShadow: {
        'fancy': '0 8px 30px rgba(17,24,39,0.08)'
      }
    },
  },
  plugins: [],
}
