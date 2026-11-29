import DefaultTheme from 'vitepress/theme'
import type { Theme } from 'vitepress'
import ApiIndex from './components/ApiIndex.vue'
import './custom.css'

export default {
  extends: DefaultTheme,
  enhanceApp({ app }) {
    app.component('ApiIndex', ApiIndex)
  },
} satisfies Theme
