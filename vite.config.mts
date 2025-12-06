import { defineConfig } from 'vite'
import RubyPlugin from 'vite-plugin-ruby'

export default defineConfig({
  plugins: [
    RubyPlugin(),
  ],
  esbuild: {
    jsx: 'automatic',
    jsxDev: false,
  },
  server: {
    hmr: {
      host: 'localhost',
    },
  },
})
