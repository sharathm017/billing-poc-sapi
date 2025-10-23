%dw 2.0
output application/java
var ts = if (payload.timestamp is Array) payload.timestamp[0] else payload.timestamp
---
"<html>" ++
"<body>" ++
"<h2>Prescription Failure Confirmation</h2>" ++
"<p>Patient ID: " ++ (vars.originalPayload.patientId default "") ++ "</p>" ++
"<p>Doctor ID: " ++ (vars.originalPayload.doctorId default "") ++ "</p>" ++
"<p>Appointment ID: " ++ (vars.originalPayload.appointmentId default "") ++ "</p>" ++
"<p>Error Message: " ++ "Please verify patient\, doctor\, and appointment IDs." ++ "</p>" ++
"<p>Timestamp: " ++ (ts default "") ++ "</p>" ++
"</body></html>"
