puts "Seeding database..."

acme = Organization.create!(name: "Acme Health")
summit = Organization.create!(name: "Summit Medical")

acme_users = [
  User.create!(name: "Alice Johnson", email: "alice@acmehealth.com", organization: acme),
  User.create!(name: "Bob Martinez", email: "bob@acmehealth.com", organization: acme),
  User.create!(name: "Carol Lee", email: "carol@acmehealth.com", organization: acme),
  User.create!(name: "Dan Wilson", email: "dan@acmehealth.com", organization: acme)
]

summit_users = [
  User.create!(name: "Eva Chen", email: "eva@summitmed.com", organization: summit),
  User.create!(name: "Frank Davis", email: "frank@summitmed.com", organization: summit),
  User.create!(name: "Grace Kim", email: "grace@summitmed.com", organization: summit)
]

acme_users.each do |user|
  TrainingRecord.create!(title: "HIPAA Fundamentals", status: "completed", completed_at: 3.days.ago, user: user)
  TrainingRecord.create!(title: "Bloodborne Pathogens", status: "pending", completed_at: nil, user: user)
end
TrainingRecord.create!(title: "Fire Safety Annual", status: "expired", completed_at: 1.year.ago, user: acme_users.first)
TrainingRecord.create!(title: "CPR Recertification", status: "completed", completed_at: 1.week.ago, user: acme_users.last)

summit_users.each do |user|
  TrainingRecord.create!(title: "OSHA Compliance", status: "completed", completed_at: 5.days.ago, user: user)
  TrainingRecord.create!(title: "Patient Privacy", status: "pending", completed_at: nil, user: user)
end
TrainingRecord.create!(title: "Emergency Response", status: "expired", completed_at: 6.months.ago, user: summit_users.first)

[
  { title: "Annual HIPAA Review", description: "Complete annual HIPAA compliance review", required: true, completed: true },
  { title: "Background Check", description: "Submit updated background check", required: true, completed: false },
  { title: "Equipment Calibration Log", description: "Verify all equipment calibrated this quarter", required: true, completed: false },
  { title: "Staff Meeting Attendance", description: "Attend monthly all-hands meeting", required: false, completed: true },
  { title: "Incident Report Training", description: "Complete incident reporting procedure training", required: true, completed: false }
].each { |attrs| ComplianceItem.create!(organization: acme, **attrs) }

[
  { title: "Infection Control Protocol", description: "Review updated infection control procedures", required: true, completed: true },
  { title: "License Renewal", description: "Submit license renewal documentation", required: true, completed: false },
  { title: "Safety Drill Participation", description: "Participate in quarterly safety drill", required: true, completed: true },
  { title: "Continuing Education Hours", description: "Log 20 CE hours for the year", required: false, completed: false }
].each { |attrs| ComplianceItem.create!(organization: summit, **attrs) }

puts "Seeded: #{Organization.count} orgs, #{User.count} users, #{TrainingRecord.count} training records, #{ComplianceItem.count} compliance items"
