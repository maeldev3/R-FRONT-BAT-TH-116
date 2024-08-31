<template>
  <div class="pdf-container"></div>
</template>

<script>
// import PSPDFKit from "pspdfkit";
import PSPDFKit from "pspdfkit";




/**
 * PSPDFKit for Web example component.
 */
export default {
  name: 'PSPDFKit',
  /**
	 * The component receives `pdfFile` as a prop, which is type of `String` and is required.
	 */
  props: {
    pdfFile: {
      type: String,
      required: true,
    },
  },
  /**
	* We wait until the template has been rendered to load the document into the library.
	*/
  mounted() {
    this.loadPSPDFKit().then((instance) => {
      this.$emit("loaded", instance);
    });
  },
  /**
	 * We watch for `pdfFile` prop changes and trigger unloading and loading when there's a new document to load.
	 */
  watch: {
    pdfFile(val) {
      if (val) {
        this.loadPSPDFKit();
      }
    },
  },
  /**
	 * Our component has the `loadPSPDFKit` method. This unloads and cleans up the component and triggers document loading.
	 */
  methods: {
    async loadPSPDFKit() {
      PSPDFKit.unload(".pdf-container");
      return PSPDFKit.load({
        // access the pdfFile from props
        document: this.pdfFile,
        // baseUrl: "/js/pspdfkit-lib/",
        container: ".pdf-container",
        licenseKey: "paHQUyr1Eez0Le2UHtXbnmkUvOLOMKqXmLM8oJ8Y3B1GZEBKEQw-PDEFZAgfRYEf58quaHH3WQlwGhjVIIHGB4a9hRlwV4t4Qeuhac9DE5X-qLGvEnNjGby1T7W_H781gBKV1RZ6sW0NKf2qhirW72HM95S3sYFJi7sUP1D1I5NhP0eP8rPpmclowVFGe7XPZeXJAAOzEJmhjBOH5cztd0QRrHFBzZxed28_I4dmfrnJbtG6fjVU7kj12aCS-lkTdOjA59pkNz-wsPUORQLE3gHZQQSowLPWpprqXDL0zwzPuWPoRgRXJkF59zMT5xDZMGbrpD26Bn4QaQALTGLzLqd46v5KkLK1vAcKfhNxdsJF0i8Ht4p_0_YjEfua", // Add your PSPDFKit license key here
      });
    },
  },

  /**
	 * Clean up when the component is unmounted so it's ready to load another document (not needed in this example).
	 */
  beforeUnmount() {
    PSPDFKit.unload(".pdf-container");
  },
};
</script>


<style scoped>
.pdf-container {
  height: 100vh;
}
</style>