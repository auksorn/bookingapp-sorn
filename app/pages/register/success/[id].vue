<script setup lang="ts">
import moment from "moment";
import bg from "~/assets/images/success-bg.png";
const route = useRoute();

const data = ref<{
  id: number;
  flight_date: string;
  passenger_adult: number;
  passenger_child: number;
  flight_type: string;
  optional_service: Array<string>;
  promo_code: string;
  contact_firstname: string;
  contact_lastname: string;
  contact_email: string;
  contact_phone: string;
  contact_social: string;
  customers: Array<{
    age: number;
    weight: number;
    lastname: string;
    firstname: string;
    nationality: string;
  }>;
  customers_child: Array<{
    age: number;
    weight: number;
    lastname: string;
    firstname: string;
    nationality: string;
  }>;
  remark: string;
  create_at: string;
  is_confirm: boolean;
}>();

onMounted(async () => {
  const res = await fetch(`/api/registration?id=${route.params.id}`, {
    method: "GET",
  });
  data.value = await res.json();
});
</script>

<template>
  <div
    class="bg-cover bg-center bg-no-repeat"
    :style="{
      backgroundImage: `url(${bg})`,
    }"
  >
    <div class="backdrop-blur-sm min-h-[100vh] pt-32 flex justify-center px-8">
      <div
        class="bg-white rounded-[20px] shadow-lg w-full h-fit max-w-[600px] p-6 space-y-4"
      >
        <div class="text-center">
          <IconsIconSuccess class="text-green-500 mx-auto size-[120px]" />
          <p class="text-3xl">Booking Success!</p>
          <p class="text-neutral-500 font-light">
            Get ready for an unforgettable adventure
          </p>
        </div>
        <hr class="border-neutral-200" />
        <div class="space-y-4">
          <p class="text-lg">Booking Informations</p>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <p class="font-light test-sm text-neutral-500">Date</p>
              <p>{{ moment(data?.flight_date).format("DD MMMM YYYY") }}</p>
            </div>
            <div>
              <p class="font-light test-sm text-neutral-500">Type</p>
              <p>{{ data?.flight_type || "-" }}</p>
            </div>
            <div>
              <p class="font-light test-sm text-neutral-500">Passengers</p>
              <p>
                {{ data?.passenger_adult }} Adult(s)
                {{
                  data?.passenger_child
                    ? ", " + data?.passenger_child + " Child(s)"
                    : ""
                }}
              </p>
            </div>
          </div>
          <div class="flex flex-col items-center">
            <img
              :src="`https://quickchart.io/qr?size=200&text=${route.params.id}`"
            />
            <p class="text-neutral-500 text-xs">
              **Please present this QR code to the flight attendant**
            </p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
