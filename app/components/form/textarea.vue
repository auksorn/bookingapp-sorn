<script setup lang="ts">
const model = defineModel<string | number>({ default: "" });

withDefaults(
  defineProps<{
    label?: string;
    type?: string;
    placeholder?: string;
    required?: boolean;
    error?: string;
    labelWidth?: string;
    inputWidth?: string;
    min?: string;
    max?: string;
  }>(),
  {
    label: "Label",
    type: "text",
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
      <textarea
        v-model="model"
        :type="type"
        class="outline-none ring w-full ring-neutral-400 rounded-lg p-2 placeholder:text-neutral-400"
        :class="{ 'ring-2 ring-red-500': error, 'text-neutral-400': !model }"
        :placeholder="placeholder || 'Enter ' + (label || 'Label')"
        :min="min"
        :max="max"
      />
      <p class="text-red-500 text-sm">
        {{ error }}
      </p>
    </div>
  </div>
</template>
