/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{js,ts,jsx,tsx}"],
  theme: {
    extend: {
      colors: {
        bg: {
          primary: '#080B14',
          secondary: '#0D1117',
          card: '#0F1623',
          elevated: '#141D2B',
          border: '#1A2535',
        },
        accent: {
          purple: '#7C5CF6',
          'purple-light': '#9D82FF',
          'purple-dim': '#7C5CF620',
        },
        profit: '#22C55E',
        loss: '#EF4444',
        warn: '#F59E0B',
        text: {
          primary: '#F0F4FF',
          secondary: '#8A9BBE',
          muted: '#4A5A72',
        }
      },
      fontFamily: {
        display: ['Space Grotesk', 'sans-serif'],
        body: ['DM Sans', 'sans-serif'],
        mono: ['JetBrains Mono', 'monospace'],
      },
      boxShadow: {
        card: '0 1px 3px rgba(0,0,0,0.4), 0 0 0 1px rgba(26,37,53,0.8)',
        glow: '0 0 20px rgba(124,92,246,0.15)',
        'glow-profit': '0 0 15px rgba(34,197,94,0.1)',
        'glow-loss': '0 0 15px rgba(239,68,68,0.1)',
      }
    },
  },
  plugins: [],
}
