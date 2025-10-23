%dw 2.0
output text/csv
---
{
    patientId: payload.prescription.patientId,
    doctorId: payload.prescription.doctorId,
    appointmentId: payload.prescription.appointmentId,
    medicines: payload.prescription.medicines joinBy "|",
    totalCost: payload.billingDetails.totalCost,
    timestamp: payload.timestamp
}