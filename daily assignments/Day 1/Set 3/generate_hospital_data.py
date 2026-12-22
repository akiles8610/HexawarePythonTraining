
import csv
import random
from datetime import datetime, timedelta

with open("patients.csv", "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow(["patientId", "patientName", "age", "department"])

    departments = ["Cardiology", "Neurology", "Orthopedics", "Pediatrics", "General"]

    for i in range(1, 20001):
        writer.writerow([
            i,
            "Patient" + str(i),
            random.randint(1, 90),
            random.choice(departments)
        ])


with open("appointments.csv", "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "appointmentId",
        "patientId",
        "doctorId",
        "urgency",
        "arrivalTime",
        "startTime",
        "endTime"
    ])

    start = datetime(2026, 12, 18, 8, 0, 0)

    for i in range(1, 1001):
        patient_id = random.randint(1, 20000)
        doctor_id = "D" + str(random.randint(1, 20))
        urgency = random.randint(1, 5)

        arrival = start + timedelta(minutes=random.randint(0, 480))
        appointment_start = start + timedelta(minutes=random.randint(0, 480))
        duration = random.choice([15, 20, 30, 45, 60])
        appointment_end = appointment_start + timedelta(minutes=duration)

        writer.writerow([
            i,
            patient_id,
            doctor_id,
            urgency,
            arrival.strftime("%Y-%m-%d %H:%M:%S"),
            appointment_start.strftime("%Y-%m-%d %H:%M:%S"),
            appointment_end.strftime("%Y-%m-%d %H:%M:%S")
        ])

print("20,000 patients generated successfully!")
print("1,000 appointments generated successfully!")
