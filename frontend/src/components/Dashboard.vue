<template>
  <div class="dashboard">
    <div v-if="loading" class="loading">Loading...</div>
    <div v-else-if="error" class="error">{{ error }}</div>
    <div v-else>
      <TrainingTable :records="trainingRecords" />
      <ComplianceList :items="complianceItems" @toggle-complete="markComplete" />
    </div>
  </div>
</template>

<script>
import { getTrainingRecords, getComplianceItems, updateComplianceItem } from '../api/client.js'
import TrainingTable from './TrainingTable.vue'
import ComplianceList from './ComplianceList.vue'

export default {
  name: 'Dashboard',
  components: { TrainingTable, ComplianceList },
  props: {
    orgId: {
      type: Number,
      required: true
    }
  },
  data() {
    return {
      trainingRecords: [],
      complianceItems: [],
      loading: false,
      error: null
    }
  },
  watch: {
    orgId: {
      immediate: true,
      handler(newOrgId) {
        this.fetchData(newOrgId)
      }
    }
  },
  methods: {
    async fetchData(orgId) {
      this.loading = true
      this.error = null
      try {
        const [recordsRes, itemsRes] = await Promise.all([
          getTrainingRecords(orgId),
          getComplianceItems(orgId)
        ])
        this.trainingRecords = recordsRes.data
        this.complianceItems = itemsRes.data
      } catch (err) {
        this.error = 'Failed to load dashboard data.'
      } finally {
        this.loading = false
      }
    },
    async markComplete(item) {
      try {
        await updateComplianceItem(item.id, { completed: true })
      } catch (err) {
        this.error = 'Failed to update compliance item.'
      }
    }
  }
}
</script>

<style scoped>
.dashboard {
  max-width: 900px;
  margin: 0 auto;
}

.loading {
  text-align: center;
  padding: 2rem;
  color: #718096;
}

.error {
  background: #fed7d7;
  color: #742a2a;
  padding: 0.75rem 1rem;
  border-radius: 6px;
  margin-bottom: 1rem;
}
</style>
