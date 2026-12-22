
import csv

appointments = []

with open("appointments.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        appointments.append(row)


booked_slots = set()
duplicates = []

for appointment in appointments:
    patient_id = appointment["patientId"]
    slot = appointment["startTime"]

    key = (patient_id, slot)

    if key in booked_slots:
        duplicates.append(appointment["appointmentId"])
    else:
        booked_slots.add(key)


print("Total appointments:", len(appointments))
print("Double bookings found:", len(duplicates))

print("\nDuplicate appointment IDs:")

for appointment_id in duplicates[:10]:
    print(appointment_id)
