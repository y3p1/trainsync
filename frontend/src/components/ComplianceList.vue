<template>
  <div class="compliance-list">
    <h2>Compliance Checklist</h2>
    <ul v-if="items.length">
      <li v-for="item in items" :key="item.id" class="compliance-item">
        <label>
          <input
            type="checkbox"
            :checked="item.completed"
            :disabled="item.completed"
            @change="$emit('toggle-complete', item)"
          />
          <span :class="{ completed: item.completed }">
            {{ item.title }}
            <span v-if="item.required" class="required-badge">Required</span>
          </span>
        </label>
        <p class="description">{{ item.description }}</p>
      </li>
    </ul>
    <p v-else class="empty">No compliance items found.</p>
  </div>
</template>

<script>
export default {
  name: 'ComplianceList',
  props: {
    items: {
      type: Array,
      default: () => []
    }
  },
  emits: ['toggle-complete']
}
</script>

<style scoped>
.compliance-list {
  margin-bottom: 2rem;
}

ul {
  list-style: none;
  padding: 0;
}

.compliance-item {
  padding: 0.75rem 0;
  border-bottom: 1px solid #e2e8f0;
}

label {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  cursor: pointer;
  font-weight: 500;
}

input[type="checkbox"] {
  width: 1.1rem;
  height: 1.1rem;
}

.completed {
  text-decoration: line-through;
  color: #a0aec0;
}

.required-badge {
  background: #e53e3e;
  color: white;
  font-size: 0.7rem;
  padding: 0.1rem 0.4rem;
  border-radius: 8px;
  margin-left: 0.5rem;
  font-weight: 600;
}

.description {
  margin: 0.25rem 0 0 1.6rem;
  font-size: 0.85rem;
  color: #718096;
}

.empty {
  color: #a0aec0;
  font-style: italic;
}
</style>
