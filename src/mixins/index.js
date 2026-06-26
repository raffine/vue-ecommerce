export const apiMixin = {
  computed: {
    apiURL() {
      return 'https://dummyjson.com';
    },
  },
};

const mixins = {
  apiMixin,
};

export default mixins;
