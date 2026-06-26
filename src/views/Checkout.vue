<template>
  <div style="padding: 0 170px">
    <a-row :gutter="[50, 0]">
      <a-col
        :xl="{ span: 12 }"
        :lg="{ span: 12 }"
        :md="{ span: 12 }"
        :xs="{ span: 24 }"
      >
        <h3 class="main-heading">billing detail</h3>
        <a-form ref="formRef" :model="formState" :rules="rules" layout="vertical">
          <a-row :gutter="[15, 0]">
            <a-col :span="24">
              <a-form-item label="Country" name="Country">
                <a-select
                  size="large"
                  v-model:value="formState.Country"
                  placeholder="Country"
                >
                  <a-select-option value="Pakistan"> Pakistan </a-select-option>
                  <a-select-option value="India"> India </a-select-option>
                </a-select>
              </a-form-item>
            </a-col>
            <a-col :span="24">
              <a-form-item label="Email" name="email">
                <a-input
                  size="large"
                  placeholder="Email"
                  v-model:value="formState.email"
                />
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="Frist Name" name="frist_name">
                <a-input
                  size="large"
                  placeholder="Frist Name"
                  v-model:value="formState.frist_name"
                />
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="Last Name" name="last_name">
                <a-input
                  size="large"
                  placeholder="Last Name"
                  v-model:value="formState.last_name"
                />
              </a-form-item>
            </a-col>
            <a-col :span="24">
              <a-form-item label="Address" name="address">
                <a-input
                  size="large"
                  placeholder="Address"
                  v-model:value="formState.address"
                />
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="City" name="city">
                <a-input
                  size="large"
                  placeholder="City"
                  v-model:value="formState.city"
                />
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="State" name="state">
                <a-input
                  size="large"
                  placeholder="State"
                  v-model:value="formState.state"
                />
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="Zip Code" name="zip">
                <a-input
                  size="large"
                  placeholder="Zip Code"
                  v-model:value="formState.zip"
                />
              </a-form-item>
            </a-col>
            <a-col :span="12">
              <a-form-item label="Phone" name="phone">
                <a-input
                  size="large"
                  placeholder="Phone"
                  v-model:value="formState.phone"
                />
              </a-form-item>
            </a-col>
            <a-col :span="24">
              <a-form-item label="Order Notes">
                <a-textarea
                  placeholder="Order Notes"
                  :rows="4"
                  v-model:value="formState.notes"
                />
              </a-form-item>
            </a-col>
          </a-row>
          <br />
        </a-form>
      </a-col>
      <a-col
        :xl="{ span: 12 }"
        :lg="{ span: 12 }"
        :md="{ span: 12 }"
        :xs="{ span: 24 }"
      >
        <div>
          <h3 class="main-heading">Your Order</h3>
          <div class="order-box">
            <a-table
              :columns="columns"
              :data-source="getBillBreakDown"
              :scroll="{ y: 200, x: 200 }"
            />
            <a-alert :message="'total Bill ' + getTotalBill" type="success" />
            <div style="padding: 5px"></div>
            <a-collapse accordion>
              <a-collapse-panel
                key="1"
                header="Direct bank Tranfer"
                :show-arrow="false"
              >
                <p>
                  Make your payment directly into our bank account. Please use
                  your Order ID as the payment reference. Your order won’t be
                  shipped until the funds have cleared in our account.
                </p>
              </a-collapse-panel>
              <a-collapse-panel key="2" header="Paypal" :show-arrow="false">
                <p>
                  Pay via PayPal; you can pay with your credit card if you don’t
                  have a PayPal account.
                </p>
              </a-collapse-panel>
            </a-collapse>
            <a-button
              type="primary"
              block
              :disabled="cart.length == 0"
              style="margin-top: 20px"
              @click="handleSubmit"
            >
              Place Order
            </a-button>
          </div>
        </div>
      </a-col>
    </a-row>
  </div>
</template>

<script>
import { mapState, mapGetters, mapMutations } from 'vuex';
import { Modal } from 'ant-design-vue';

const columns = [
  {
    title: 'Title',
    dataIndex: 'title',
    key: 'title',
    width: 120,
  },
  {
    title: 'Count',
    dataIndex: 'value',
    key: 'value',
    width: 80,
  },
  {
    title: 'Total/Product',
    dataIndex: 'total',
    key: 'total',
    width: 80,
    ellipsis: true,
  },
];

export default {
  data() {
    return {
      columns,
      formState: {
        Country: undefined,
        email: '',
        frist_name: '',
        last_name: '',
        address: '',
        city: '',
        state: '',
        zip: '',
        phone: '',
        notes: '',
      },
      rules: {
        Country: [
          { required: true, message: 'Please select your Country!' },
        ],
        email: [{ required: true, message: 'Please input your Email!' }],
        frist_name: [
          { required: true, message: 'Please input your Frist Name!' },
        ],
        last_name: [
          { required: true, message: 'Please input your Last Name!' },
        ],
        address: [{ required: true, message: 'Please input your address!' }],
        city: [{ required: true, message: 'Please input your City!' }],
        state: [{ required: true, message: 'Please input your State!' }],
        zip: [{ required: true, message: 'Please input your Zip code!' }],
        phone: [{ required: true, message: 'Please input your Phone number!' }],
      },
    };
  },
  computed: {
    ...mapState(['cart']),
    ...mapGetters(['getTotalBill', 'getBillBreakDown']),
  },
  methods: {
    ...mapMutations(['clearCart']),
    handleSubmit() {
      this.$refs.formRef
        .validate()
        .then(() => {
          const message = `Hi ${
            this.formState.frist_name || ''
          } your order is placed on address ${
            this.formState.address
          } with total bill of ${this.getTotalBill}`;
          Modal.success({
            title: 'Order placed',
            content: message,
          });
          this.clearCart();
          this.$refs.formRef.resetFields();
        })
        .catch(() => {
          // validation failed – errors are shown inline by the form
        });
    },
  },
};
</script>

<style scoped>
.main-heading {
  font-size: 26px;
  font-weight: 600;
  margin: 20px 0;
  padding: 0 0 10px 0;
  text-transform: capitalize;
  border-bottom: 1px solid #eaedff;
  text-align: left;
}
.ant-form {
  text-align: left;
}
.ant-form .ant-form-item {
  margin-bottom: 4px;
}
.order-box {
  margin-top: 58px;
  padding: 30px 40px 45px;
  border: 3px solid #eaedff;
}
</style>
