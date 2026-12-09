// titik masuk aplikasi: bikin app Vue, pasang router, lalu tempel ke <div id="app"> di index.html.
// urutan import CSS penting: token dulu (isi variabel), baru file lain yang memakainya.
import { createApp } from 'vue'
import App from './App.vue'
import router from './router'

import './styles/tokens.css'
import './styles/layout.css'
import './styles/komponen.css'
import './styles/tema.css'
import './styles/responsif.css'

createApp(App).use(router).mount('#app')
