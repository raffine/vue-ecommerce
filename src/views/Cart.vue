<template>
  <div style="padding: 50px 30px">
    <a-row :gutter="[50, 0]">
      <a-col
        :xl="{ span: 16 }"
        :lg="{ span: 16 }"
        :md="{ span: 12 }"
        :xs="{ span: 24 }"
      >
        <a-list
          class="demo-loadmore-list"
          item-layout="horizontal"
          :data-source="cart"
        >
          <template #renderItem="{ item }">
            <a-list-item style="min-height: 150px">
              <template #actions>
                <a-button
                  @click="increaseNumber(item.id)"
                  type="primary"
                  shape="circle"
                >
                  +
                </a-button>
                <a-button
                  @click="decreaseCount(item.id)"
                  type="primary"
                  shape="circle"
                >
                  -
                </a-button>
                <a-button @click="deleteProduct(item.id)" danger shape="circle">
                  <delete-outlined />
                </a-button>
              </template>

              <a-list-item-meta :description="item.description">
                <template #title>
                  <h3>{{ item.title }}</h3>
                </template>
                <template #avatar>
                  <img width="100px" alt="logo" :src="item.thumbnail" />
                </template>
              </a-list-item-meta>
              <div class="list-count">{{ item.value }}</div>
            </a-list-item>
          </template>
        </a-list>
      </a-col>
      <a-col
        :xl="{ span: 8 }"
        :lg="{ span: 8 }"
        :md="{ span: 12 }"
        :xs="{ span: 24 }"
      >
        <a-affix :offset-top="120">
          <a-row>
            <a-col :span="16">
              <a-alert :message="'total Bill ' + getTotalBill" type="success" />
            </a-col>
            <a-col :span="8">
              <a-button type="primary" @click="gotoCheckoutPage">
                Checkout
              </a-button></a-col
            >
          </a-row>
          <br />
          <a-table
            :columns="columns"
            :data-source="getBillBreakDown"
            :scroll="{ y: 440, x: 200 }"
          />
        </a-affix>
      </a-col>
    </a-row>
    <!-- <div v-show="cart.length === 0">nothing to show in cart</div> -->
  </div>
</template>

<script>
import { mapState, mapMutations, mapGetters } from 'vuex';
import { DeleteOutlined } from '@ant-design/icons-vue';

const columns = [
  {
    title: 'Title',
    dataIndex: 'title',
    key: 'title',
    width: 80,
  },
  {
    title: 'Count',
    dataIndex: 'value',
    key: 'value',
    width: 80,
  },
  {
    title: 'Price',
    dataIndex: 'price',
    key: 'price',
    width: 80,
    ellipsis: true,
  },
  {
    title: 'Total/Product',
    dataIndex: 'total',
    key: 'total',
    width: 120,
    ellipsis: true,
  },
];

export default {
  components: { DeleteOutlined },
  data() {
    return {
      columns,
    };
  },
  computed: {
    ...mapState(['cart']),
    ...mapGetters(['getTotalBill', 'getBillBreakDown']),
  },
  methods: {
    ...mapMutations(['increaseCount', 'decreaseCount', 'removeProduct']),
    gotoCheckoutPage() {
      this.$router.push('/checkout');
    },
    increaseNumber(id) {
      this.increaseCount(id);
    },
    deleteProduct(id) {
      this.removeProduct(id);
    },
  },
};
</script>

<style>
.ant-list-item {
  position: relative;
  text-align: left;
}
.ant-list-item .list-count {
  position: absolute;
  top: 22px;
  right: 68px;
}
.ant-list-item-meta {
  align-items: center !important;
}
</style>
