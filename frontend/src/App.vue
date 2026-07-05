<template>
  <div id="app">
    <header>
      <h1>TrainSync</h1>
      <div class="org-selector">
        <label for="org">Organization:</label>
        <select id="org" v-model="selectedOrgId" @change="onOrgChange">
          <option :value="null" disabled>Select an organization</option>
          <option v-for="org in organizations" :key="org.id" :value="org.id">
            {{ org.name }}
          </option>
        </select>
      </div>
    </header>

    <main>
      <Dashboard v-if="selectedOrgId" :orgId="selectedOrgId" />
      <p v-else class="prompt">Select an organization to view the dashboard.</p>
    </main>
  </div>
</template>

<script>
import { getOrganizations } from './api/client.js'
import Dashboard from './components/Dashboard.vue'

export default {
  name: 'App',
  components: { Dashboard },
  data() {
    return {
      organizations: [],
      selectedOrgId: null
    }
  },
  async mounted() {
    try {
      const res = await getOrganizations()
      this.organizations = res.data
    } catch (err) {
      console.error('Failed to load organizations:', err)
    }
  },
  methods: {
    onOrgChange() {
      // triggers Dashboard watch via selectedOrgId prop
    }
  }
}
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  background: #f7fafc;
  color: #2d3748;
}

#app {
  max-width: 960px;
  margin: 0 auto;
  padding: 1rem;
}

header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 1rem 0 2rem;
  border-bottom: 2px solid #e2e8f0;
  margin-bottom: 2rem;
}

h1 {
  font-size: 1.5rem;
  color: #2b6cb0;
}

h2 {
  font-size: 1.2rem;
  margin-bottom: 1rem;
  color: #2d3748;
}

.org-selector {
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.org-selector label {
  font-weight: 500;
  font-size: 0.9rem;
}

.org-selector select {
  padding: 0.4rem 0.8rem;
  border: 1px solid #cbd5e0;
  border-radius: 6px;
  font-size: 0.9rem;
  background: white;
}

.prompt {
  text-align: center;
  padding: 3rem;
  color: #a0aec0;
  font-size: 1.1rem;
}
</style>
