<template>
  <div>
    <nav
      class="fixed w-full top-0 z-50 bg-gradient-to-b from-black/30 to-transparent"
    >
      <div
        class="flex flex-wrap justify-center sm:justify-between gap-4 p-4 sm:px-32 items-center text-shadow-lg max-w-[1920px] mx-auto text-white"
      >
        <RouterLink to="/" class="sm:text-5xl text-3xl font-medium"
          >BalloonThailand</RouterLink
        >
        <div class="flex justify-center gap-4 items-center text-xl">
          <a href="/#home" class="hover:scale-110 transition-all">Home</a>
          <NuxtLink
            to="/register"
            class="bg-black rounded-full py-2 px-4 text-nowrap"
          >
            Book Now
          </NuxtLink>
        </div>
      </div>
    </nav>
    <div class="max-w-[1920px] mx-auto">
      <slot />
    </div>
  </div>
</template>
