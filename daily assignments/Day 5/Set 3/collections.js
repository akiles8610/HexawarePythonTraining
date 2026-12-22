
use("HospitalClinicalDB");

// 1. Create collection with schema validation
db.createCollection("ClinicalNotes", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["patientId", "diagnosis", "noteType"],
            properties: {
                patientId: {
                    bsonType: "string",
                    description: "Patient ID is required"
                },
                diagnosis: {
                    bsonType: "string"
                },
                noteType: {
                    enum: ["general", "detailed"]
                },
                symptoms: {
                    bsonType: "array",
                    items: { bsonType: "string" }
                },
                prescription: {
                    bsonType: "string"
                },
                doctorObservation: {
                    bsonType: "string"
                },
                followUpRequired: {
                    bsonType: "bool"
                },
                testResults: {
                    bsonType: "object"
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});

// 2. Insert documents with two different shapes
db.ClinicalNotes.insertMany([
    {
        patientId: "P001",
        diagnosis: "Fever",
        noteType: "general",
        symptoms: ["High temperature", "Headache"],
        prescription: "Medicine A",
        followUpRequired: true
    },
    {
        patientId: "P002",
        diagnosis: "Migraine",
        noteType: "detailed",
        symptoms: ["Headache", "Nausea", "Sensitivity to light"],
        prescription: "Medicine B",
        doctorObservation: "Patient requires rest",
        followUpRequired: true,
        testResults: {
            bloodPressure: "120/80",
            condition: "Stable"
        }
    },
    {
        patientId: "P003",
        diagnosis: "Knee Pain",
        noteType: "general",
        symptoms: ["Joint pain"],
        prescription: "Medicine C",
        followUpRequired: false
    },
    {
        patientId: "P004",
        diagnosis: "Skin Allergy",
        noteType: "detailed",
        symptoms: ["Itching", "Redness"],
        prescription: "Medicine D",
        doctorObservation: "Allergic reaction observed",
        followUpRequired: true,
        testResults: {
            allergyStatus: "Positive",
            severity: "Mild"
        }
    },
    {
        patientId: "P005",
        diagnosis: "Fever",
        noteType: "general",
        symptoms: ["Temperature", "Weakness"],
        prescription: "Medicine E",
        followUpRequired: false
    }
]);

// 3. Display all clinical notes
db.ClinicalNotes.find();

// 4. Find clinical notes by diagnosis
db.ClinicalNotes.find({
    diagnosis: "Fever"
});

// 5. Find migraine patients
db.ClinicalNotes.find({
    diagnosis: "Migraine"
});

// 6. Find detailed clinical notes
db.ClinicalNotes.find({
    noteType: "detailed"
});

// 7. Count total documents
db.ClinicalNotes.countDocuments({});
