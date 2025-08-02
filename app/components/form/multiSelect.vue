<script setup lang="ts">
import { onClickOutside } from "@vueuse/core";
import moment from "moment";

const model = defineModel<string[]>({ default: [] });

withDefaults(
  defineProps<{
    label?: string;
    placeholder?: string;
    required?: boolean;
    error?: string;
    labelWidth?: string;
    inputWidth?: string;
    options?: {
      name: string;
      value: string;
    }[];
  }>(),
  {
    label: "Label",
    placeholder: "",
    required: false,
    error: "",
  }
);

const optionRef = ref(null);
const openOption = ref(false);

onClickOutside(optionRef, () => {
  openOption.value = false;
});
</script>

<template>
  <div class="md:flex gap-4 w-full">
    <label
      class="w-[220px] text-end text-neutral-600 pt-2"
      :style="{
        minWidth: `${labelWidth || '220px'} !important`,
      }"
    >
      <span v-if="required" class="text-red-500">*</span> {{ label }}
    </label>
    <div
      class="space-y-2 flex-grow"
      :style="{
        maxWidth: inputWidth,
      }"
    >
      <div ref="optionRef" class="relative">
        <button
          class="outline-none text-start ring w-full ring-neutral-400 rounded-lg p-2"
          :class="{
            'ring-2 ring-red-500': error,
            ' text-neutral-400': !model,
          }"
          @click="openOption = true"
        >
          <p v-if="!model.length" class="text-neutral-400">
            {{ placeholder || "Placeholder" }}
          </p>
          <div class="flex gap-2 flex-wrap">
            <div
              v-for="m in model"
              class="bg-neutral-100 flex text-nowrap px-3 rounded-full text-neutral-800"
            >
              {{ options?.find((o) => o.value === m)?.name }}
              <button
                class="cursor-pointer pl-2"
                @click.stop="
                  () => {
                    model = model.filter((mo) => mo !== m);
                  }
                "
              >
                x
              </button>
            </div>
          </div>
        </button>
        <div
          v-if="openOption"
          class="w-full absolute bg-white border flex flex-col rounded-lg border-neutral-200 translate-y-1 max-h-[300px] overflow-y-auto"
        >
          <button
            v-for="o in options"
            class="p-2 text-start hover:bg-neutral-100 cursor-pointer"
            :class="{
              'bg-neutral-200': model.includes(o.value),
            }"
            @click="
              () => {
                if (model.includes(o.value))
                  model = model.filter((m) => m !== o.value);
                else model.push(o.value);
                openOption = false;
              }
            "
          >
            <span :class="{ 'text-transparent': !model.includes(o.value) }"
              >✔</span
            >
            {{ o.name }}
          </button>
        </div>
      </div>
      <p class="text-red-500 text-sm">
        {{ error }}
      </p>
    </div>
  </div>
</template>
