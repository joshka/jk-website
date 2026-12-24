// @ts-check
import { defineConfig } from 'astro/config';

import tailwindcss from '@tailwindcss/vite';

import sitemap from '@astrojs/sitemap';

const base = process.env.ASTRO_BASE_PATH ?? '/jk';

// https://astro.build/config
export default defineConfig({
  site: 'https://www.joshka.net',
  base,
  // Astro 7's default JSX whitespace rules join words across line breaks next to inline elements.
  compressHTML: true,

  vite: {
    plugins: [tailwindcss()],
  },

  markdown: {
    shikiConfig: {
      // Single dark theme, matching the hero code panel
      // (see src/components/home/Hero.astro).
      theme: 'catppuccin-mocha',
    },
  },

  integrations: [sitemap()],
});
