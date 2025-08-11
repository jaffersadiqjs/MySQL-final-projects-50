-- Tables
CREATE TABLE prescriptions (
    id INT PRIMARY KEY,
    patient_id INT,
    date DATE
);

CREATE TABLE medications (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE prescription_details (
    prescription_id INT,
    medication_id INT,
    dosage VARCHAR(50),
    FOREIGN KEY (prescription_id) REFERENCES prescriptions(id),
    FOREIGN KEY (medication_id) REFERENCES medications(id)
);

-- Sample Query: Medications for a patient
SELECT p.patient_id, m.name, pd.dosage
FROM prescription_details pd
JOIN prescriptions p ON pd.prescription_id = p.id
JOIN medications m ON pd.medication_id = m.id
WHERE p.patient_id = 1;
