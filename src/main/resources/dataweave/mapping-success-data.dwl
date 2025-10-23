%dw 2.0
output application/json
var ts = now() as String {format: "yyyyMMdd_HHmmss"}
---
{
    timestamp: ts,
    prescription: vars.originalPayload,
    billingDetails: {
        billId: "B" ++ ts[0 to 5],
        totalCost: vars.originalPayload.totalMedicineCost + 500
    },
    patientEmail: vars.originalPayload.patientEmail,
    doctorEmail: vars.originalPayload.doctorEmail
}