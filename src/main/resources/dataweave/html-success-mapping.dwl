%dw 2.0
output application/java
var ts = if (payload.timestamp is Array) payload.timestamp[0] else payload.timestamp
---
"<html>" ++
"<body>" ++
"<h2>Prescription Confirmation</h2>" ++
"<p>Prescription created successfully for patient ID: " ++ (vars.originalPayload.patientId default "") ++ "</p>" ++
"<p>Doctor ID: " ++ (vars.originalPayload.doctorId default "") ++ "</p>" ++
"<p>Appointment ID: " ++ (vars.originalPayload.appointmentId default "") ++ "</p>" ++
"<p>Total Cost: " ++ (payload.billingDetails.totalCost default "950") ++ "</p>" ++
"<p>Timestamp: " ++ (ts default "") ++ "</p>" ++
"</body></html>"
