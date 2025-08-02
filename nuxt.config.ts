import tailwindcss from "@tailwindcss/vite";

// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: "2025-07-15",
  modules: ["notivue/nuxt", "@prisma/nuxt"],
  devtools: { enabled: true },
  css: [
    "~/assets/css/main.css",
    "notivue/notification.css", // Only needed if using built-in notifications
    "notivue/animations.css", // Only needed if using built-in animations
  ],
  vite: {
    plugins: [tailwindcss()],
  },
  notivue: {
    position: "bottom-right",
    limit: 4,
    enqueue: true,
    avoidDuplicates: true,
    notifications: {
      global: {
        duration: 10000,
      },
    },
  },
});
