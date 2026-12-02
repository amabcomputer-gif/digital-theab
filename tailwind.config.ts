import type { Config } from 'tailwindcss';
const config: Config = { content: ['./src/**/*.{js,ts,jsx,tsx,mdx}'], theme: { extend: { colors: { gold: '#B99552', cream: '#FBF8F1', ink: '#29251F' }, fontFamily: { khmer: ['Noto Sans Khmer', 'sans-serif'] } } }, plugins: [] };
export default config;
