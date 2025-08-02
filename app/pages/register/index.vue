<script setup lang="ts">
import type { Registration } from "@prisma/client";
import moment from "moment";
import { push } from "notivue";

const router = useRouter();

type customer = {
  firstname: string;
  lastname: string;
  age: number;
  weight: number;
  nationality: string;
};
type customerError = {
  firstname: string;
  lastname: string;
  age: string;
  weight: string;
};

const form = ref({
  flight_date: "",
  passenger_adult: 1,
  passenger_child: 0,
  flight_type: "",
  optional_service: [],
  promo_code: "",
  contact_firstname: "",
  contact_lastname: "",
  contact_email: "",
  contact_phone: "",
  contact_social: "",
  customers: <customer[]>[
    {
      firstname: "",
      lastname: "",
      age: 0,
      weight: 0,
      nationality: "",
    },
  ],
  customers_child: <customer[]>[],
  remark: "",
});

const otherForm = ref({
  reEmail: "",
  accept_terms: false,
  accept_payment: false,
});

const errors = ref({
  flight_date: "",
  flight_type: "",
  passenger_adult: "",
  contact_firstname: "",
  contact_lastname: "",
  contact_email: "",
  reEmail: "",
});

const customersErrors = ref<customerError[]>([
  {
    firstname: "",
    lastname: "",
    age: "",
    weight: "",
  },
]);

const customersChildErrors = ref<customerError[]>([]);

const handleSubmit = async () => {
  const emailRegex =
    /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
  errors.value = {
    flight_date: !form.value.flight_date ? "Flight date is required" : "",
    flight_type: !form.value.flight_type ? "Flight type is required" : "",
    passenger_adult:
      form.value.passenger_adult < 1 || form.value.passenger_adult > 5
        ? "Passenger can only be 1-5"
        : "",
    contact_firstname: !form.value.contact_firstname
      ? "First name is required"
      : "",
    contact_lastname: !form.value.contact_lastname
      ? "Last name is required"
      : "",
    contact_email: !emailRegex.test(form.value.contact_email)
      ? "Email is invalid"
      : "",
    reEmail:
      otherForm.value.reEmail !== form.value.contact_email
        ? "Email not match!"
        : "",
  };
  form.value.customers.forEach((customer, index) => {
    if (customersErrors.value) {
      customersErrors.value[index] = {
        firstname: !customer.firstname ? "First name is required" : "",
        lastname: !customer.lastname ? "Last name is required" : "",
        age: !customer.age ? "Age is required" : "",
        weight: !customer.weight ? "Weight is required" : "",
      };
    }
  });
  form.value.customers_child.forEach((customer, index) => {
    if (customersChildErrors.value) {
      customersChildErrors.value[index] = {
        firstname: !customer.firstname ? "First name is required" : "",
        lastname: !customer.lastname ? "Last name is required" : "",
        age: !customer.age ? "Age is required" : "",
        weight: !customer.weight ? "Weight is required" : "",
      };
    }
  });

  if (Object.values(errors.value).some((error) => error)) {
    push.error("Please fill all the required fields");
    console.error(errors.value);
    return;
  }
  customersErrors.value.forEach((error) => {
    if (Object.values(error).some((error) => error)) {
      push.error("Please fill all the required fields");
      console.error(customersErrors);
      return;
    }
  });
  customersChildErrors.value.forEach((error) => {
    if (Object.values(error).some((error) => error)) {
      push.error("Please fill all the required fields");
      console.error(customersErrors);
      return;
    }
  });

  const noti = push.promise("Booking flight...");
  const res = await fetch("/api/registration", {
    method: "POST",
    body: JSON.stringify(form.value),
    headers: {
      "Content-Type": "application/json",
    },
  });

  const data = await res.json();
  if (data.id) {
    noti.resolve("Flight has been successfully booked");
    router.push("/register/success/" + data.id);
  } else {
    noti.reject("Failed to book flight");
  }
};
</script>

<template>
  <img
    src="~/assets/images/home-bg.jpg"
    class="h-[240px] w-full object-cover"
  />
  <div class="sm:p-8 p-4">
    <div class="flex items-center text-neutral-600">
      <NuxtLink to="/" class="text-black"> Home </NuxtLink>
      <IconsIconCarret class="size-[20px] -rotate-90" /> Booking Flight
    </div>
    <form
      @submit.prevent="handleSubmit()"
      class="sm:p-8 p-4 space-y-8 max-w-[800px] mx-auto"
    >
      <p class="text-3xl">Booking flight</p>
      <div class="space-y-4">
        <p class="text-lg">General Information</p>
        <div class="space-y-2">
          <FormInput
            type="date"
            v-model="form.flight_date"
            label="Your preferred flight date"
            :min="moment().add(5, 'd').format('YYYY-MM-DD')"
            required
            :error="errors.flight_date"
          />
          <FormInput
            v-model="form.passenger_adult"
            label="Number of Passenger (Adult)"
            type="number"
            input-width="200px"
            placeholder="0"
            min="1"
            max="5"
            required
            :error="errors.passenger_adult"
            @input="
              () => {
                for (let index = 0; index < form.passenger_adult; index++) {
                  form.customers.push({
                    firstname: '',
                    lastname: '',
                    age: 0,
                    weight: 0,
                    nationality: '',
                  });
                  customersErrors.push({
                    firstname: '',
                    lastname: '',
                    age: '',
                    weight: '',
                  });
                }
                form.customers.splice(form.passenger_adult);
                customersErrors.splice(form.passenger_adult);
              }
            "
          />
          <FormInput
            v-model="form.passenger_child"
            label="Number of Child (5-11 Yrs.)"
            type="number"
            input-width="200px"
            placeholder="0"
            @input="
              () => {
                for (let index = 0; index < form.passenger_child; index++) {
                  form.customers_child.push({
                    firstname: '',
                    lastname: '',
                    age: 0,
                    weight: 0,
                    nationality: '',
                  });
                  customersChildErrors.push({
                    firstname: '',
                    lastname: '',
                    age: '',
                    weight: '',
                  });
                }
                form.customers_child.splice(form.passenger_child);
                customersChildErrors.splice(form.passenger_child);
              }
            "
          />
          <FormSelect
            v-model="form.flight_type"
            label="Flight Type"
            :options="[
              { name: 'One Way', value: 'one_way' },
              { name: 'Round Trip', value: 'round_trip' },
            ]"
            required
            :error="errors.flight_type"
          />
          <FormMultiSelect
            v-model="form.optional_service"
            label="Optional Service"
            :options="[
              { name: 'One Way', value: 'one_way' },
              { name: 'Round Trip', value: 'round_trip' },
            ]"
            placeholder="Select"
          />
        </div>
      </div>
      <div class="space-y-4">
        <p class="text-lg">Contact Information</p>
        <div class="space-y-2">
          <FormInput
            v-model="form.contact_firstname"
            label="First Name"
            required
            :error="errors.contact_firstname"
          />
          <FormInput
            v-model="form.contact_lastname"
            label="Last Name"
            required
            :error="errors.contact_lastname"
          />
          <FormInput
            v-model="form.contact_email"
            label="Email"
            required
            :error="errors.contact_email"
          />
          <FormInput v-model="form.contact_phone" label="Phone" />
          <FormInput
            v-model="form.contact_social"
            label="IM (Whatsapp / Line ID / Facebook URL)"
          />
        </div>
      </div>
      <div v-for="(i, index) in form.customers" class="space-y-4">
        <p class="text-lg">Passenger {{ index + 1 }}</p>
        <div
          v-if="form.customers[index] && customersErrors[index]"
          class="space-y-2"
        >
          <FormInput
            v-model="form.customers[index].firstname"
            label="First Name"
            required
            :error="customersErrors[index].firstname"
          />
          <FormInput
            v-model="form.customers[index].lastname"
            label="Last Name"
            required
            :error="customersErrors[index].lastname"
          />
          <FormInput
            v-model="form.customers[index].age"
            type="number"
            label="Age"
            required
            :error="customersErrors[index].age"
          />
          <FormInput
            v-model="form.customers[index].weight"
            type="number"
            label="Weight"
            required
            :error="customersErrors[index].weight"
          />
          <FormSelect
            v-model="form.customers[index].nationality"
            label="Nationality"
          />
        </div>
      </div>
      <div v-for="(i, index) in form.customers_child" class="space-y-4">
        <p class="text-lg">
          Passenger (KID) {{ index + 1 + form.passenger_adult }}
        </p>
        <div
          v-if="form.customers_child[index] && customersChildErrors[index]"
          class="space-y-2"
        >
          <FormInput
            v-model="form.customers_child[index].firstname"
            label="First Name"
            required
            :error="customersChildErrors[index].firstname"
          />
          <FormInput
            v-model="form.customers_child[index].lastname"
            label="Last Name"
            required
            :error="customersChildErrors[index].lastname"
          />
          <FormInput
            v-model="form.customers_child[index].age"
            type="number"
            label="Age"
            required
            :error="customersChildErrors[index].age"
          />
          <FormInput
            v-model="form.customers_child[index].weight"
            type="number"
            label="Weight"
            required
            :error="customersChildErrors[index].weight"
          />
          <FormSelect
            v-model="form.customers_child[index].nationality"
            label="Nationality"
          />
        </div>
      </div>
      <div class="space-y-4">
        <p class="text-lg">Confirmation</p>
        <div class="space-y-2">
          <FormTextarea
            v-model="form.remark"
            label="Other Requirements / Notes"
          />
          <FormInput
            v-model="otherForm.reEmail"
            label="Re-Type Email"
            placeholder="Re-Type Email"
            required
            :error="errors.reEmail"
          />
          <div class="flex items-center gap-2">
            <input
              v-model="otherForm.accept_terms"
              id="terms"
              type="checkbox"
              class="size-[20px] accent-neutral-500"
            />
            <label for="terms" class="text-neutral-600 font-light">
              I have read and agree to the Terms and Conditions.
            </label>
          </div>
          <div class="flex items-center gap-2">
            <input
              v-model="otherForm.accept_payment"
              id="payment-terms"
              type="checkbox"
              class="size-[20px] accent-neutral-500"
            />
            <label for="payment-terms" class="text-neutral-600 font-light">
              I have read and agree to the payment terms and conditions.
            </label>
          </div>
        </div>
      </div>
      <div class="flex justify-center mb-8">
        <button
          type="submit"
          class="bg-black cursor-pointer hover:bg-neutral-800 text-white py-3 w-[200px] text-xl font-medium rounded-full disabled:!bg-neutral-500 disabled:!cursor-not-allowed"
          :disabled="!otherForm.accept_payment || !otherForm.accept_terms"
        >
          Book the flight
        </button>
      </div>
    </form>
  </div>
</template>
