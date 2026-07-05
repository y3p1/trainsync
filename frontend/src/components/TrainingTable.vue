<template>
  <div class="training-table">
    <h2>Training Records</h2>
    <table v-if="records.length">
      <thead>
        <tr>
          <th>Employee</th>
          <th>Training</th>
          <th>Status</th>
          <th>Completed</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="record in records" :key="record.id" :class="'status-' + record.status">
          <td>{{ record.user_name }}</td>
          <td>{{ record.title }}</td>
          <td>
            <span class="badge" :class="record.status">{{ record.status }}</span>
          </td>
          <td>{{ formatDate(record.completed_at) }}</td>
        </tr>
      </tbody>
    </table>
    <p v-else class="empty">No training records found.</p>
  </div>
</template>

<script>
export default {
  name: 'TrainingTable',
  props: {
    records: {
      type: Array,
      default: () => []
    }
  },
  methods: {
    formatDate(dateStr) {
      if (!dateStr) return '—'
      return new Date(dateStr).toLocaleDateString()
    }
  }
}
</script>

<style scoped>
.training-table {
  margin-bottom: 2rem;
}

table {
  width: 100%;
  border-collapse: collapse;
}

th, td {
  padding: 0.5rem 0.75rem;
  text-align: left;
  border-bottom: 1px solid #e2e8f0;
}

th {
  background: #f7fafc;
  font-weight: 600;
  font-size: 0.85rem;
  text-transform: uppercase;
  color: #4a5568;
}

.badge {
  padding: 0.2rem 0.6rem;
  border-radius: 12px;
  font-size: 0.8rem;
  font-weight: 500;
}

.badge.completed { background: #c6f6d5; color: #22543d; }
.badge.pending { background: #fefcbf; color: #744210; }
.badge.expired { background: #fed7d7; color: #742a2a; }

.empty {
  color: #a0aec0;
  font-style: italic;
}
</style>
