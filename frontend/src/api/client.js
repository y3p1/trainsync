import axios from 'axios'

const api = axios.create({
  baseURL: 'http://localhost:3000/api/v1',
  headers: {
    'Content-Type': 'application/json'
  }
})

export function getOrganizations() {
  return api.get('/organizations')
}

export function getTrainingRecords(orgId) {
  return api.get('/training_records', { params: { org_id: orgId } })
}

export function getComplianceItems(orgId) {
  return api.get('/compliance_items', { params: { org_id: orgId } })
}

export function updateComplianceItem(id, data) {
  return api.patch(`/compliance_items/${id}`, { compliance_item: data })
}
