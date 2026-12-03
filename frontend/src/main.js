import { createApp } from 'vue'
import App from './App.vue'
import router from './router'

import './styles/tokens.css'
import './styles/layout.css'
import './styles/komponen.css'
import './styles/tema.css'
import './styles/responsif.css'

createApp(App).use(router).mount('#app')