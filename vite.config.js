import { fileURLToPath, URL } from 'node:url'

import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'


// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    vue(),
    // copy({
    //   targets: [
    //     {
    //      // Spécifiez le chemin source du dossier pspdfkit-lib
    //      src: "node_modules/pspdfkit/dist/pspdfkit-lib/**/*", // Incluez tous les fichiers
    //      // Spécifiez la destination où copier le dossier dans public/js
    //      dest: 'public/js/pspdfkit-lib',
    //     },
    //   ],
    //   hook: 'writeBundle', // cela copiera les fichiers après la génération du bundle

    // }),
  ],
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src', import.meta.url)),
      // '@assets': path.resolve(__dirname, './assets'),
      // 'pspdfkit': '/js/pspdfkit-lib/pspdfkit.js', // seulement si vous avez un chemin personnalisé
    }
  }
})
