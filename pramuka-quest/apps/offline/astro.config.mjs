import { defineConfig } from "astro/config";
import alpinejs from "@astrojs/alpinejs";

export default defineConfig({
  integrations: [alpinejs()],
  server: { port: 4321 },
  vite: {
    ssr: { noExternal: ["pouchdb-browser"] },
  },
});
