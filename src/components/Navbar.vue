<template>
  <div class="nav-container">
    <router-link to="/">
      <div class="logo">Shazz</div>
    </router-link>
    <a-input-search
      placeholder="input search text"
      enter-button
      style="width: 250px"
      @search="onSearch"
      v-model:value="searchTerm"
    />
    <router-link to="/cart">
      <a-badge :count="allProductLength">
        <a href="#" class="head-example" />
        <shopping-cart-outlined
          :style="{ fontSize: '20px', marginTop: '3px', color: '#fff' }"
        />
      </a-badge>
    </router-link>
  </div>
</template>

<script>
import { mapGetters } from 'vuex';
import { ShoppingCartOutlined } from '@ant-design/icons-vue';
export default {
  name: 'Navbar',
  components: { ShoppingCartOutlined },
  data() {
    return {
      searchTerm: '',
    };
  },
  computed: {
    ...mapGetters(['allProductLength']),
  },
  methods: {
    onSearch(searchTerm) {
      if (!searchTerm) return;

      this.searchTerm = '';
      this.$router.push({ name: 'Search', params: { searchTerm } });
    },
  },
};
</script>

<style>
.nav-container {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.nav-container .logo {
  font-size: 24px;
  font-weight: bolder;
  font-style: oblique;
  text-transform: uppercase;
  font-variant: all-petite-caps;
}
</style>
