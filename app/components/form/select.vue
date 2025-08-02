<script setup lang="ts">
import moment from "moment";

const model = defineModel<string | number>({ default: "" });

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
      value: string | number;
    }[];
  }>(),
  {
    label: "Label",
    placeholder: "",
    required: false,
    error: "",
  }
);
</script>

<template>
  <div class="md:flex gap-4 w-full">
    <label
      class="w-[220px] text-end text-neutral-600 pt-2"
      :style="{
        width: `${labelWidth} !important`,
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
      <select
        v-model="model"
        class="outline-none ring w-full ring-neutral-400 rounded-lg p-2"
        :class="{
          'ring-2 ring-red-500': error,
          ' text-neutral-400': !model,
        }"
        :min="moment().add(5, 'd').format('YYYY-MM-DD')"
      >
        <option value="" class="!text-neutral-400">
          {{ placeholder || "Enter " + (label || "Label") }}
        </option>
        <option
          v-for="option in options"
          :key="option.value"
          :value="option.value"
          class="!text-black"
        >
          {{ option.name }}
        </option>
      </select>
      <p class="text-red-500 text-sm">
        {{ error }}
      </p>
    </div>
  </div>
</template>
