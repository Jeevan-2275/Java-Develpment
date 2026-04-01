USE doctor_appointment_db;

-- Insert Patients
INSERT INTO users (id, name, email, password, role) VALUES 
(1, 'Alice Johnson', 'alice@example.com', 'password123', 'PATIENT'),
(2, 'Bob Smith', 'bob@example.com', 'password123', 'PATIENT'),
(3, 'Charlie Davis', 'charlie@example.com', 'password123', 'PATIENT');

-- Insert Doctors as Users
INSERT INTO users (id, name, email, password, role) VALUES 
(4, 'Dr. Sarah Palmer', 'sarah@practo.com', 'doctor123', 'DOCTOR'),
(5, 'Dr. Michael Chen', 'michael@practo.com', 'doctor123', 'DOCTOR'),
(6, 'Dr. Priya Sharma', 'priya@practo.com', 'doctor123', 'DOCTOR'),
(7, 'Dr. David Wilson', 'david@practo.com', 'doctor123', 'DOCTOR'),
(8, 'Dr. Elena Rodriguez', 'elena@practo.com', 'doctor123', 'DOCTOR'),
(9, 'Dr. James Bennett', 'james@practo.com', 'doctor123', 'DOCTOR');

-- Insert Doctor Details
INSERT INTO doctors (id, user_id, specialization, phone, photo_url, experience, rating) VALUES 
(1, 4, 'Cardiologist', '555-0101', 'https://ui-avatars.com/api/?name=Sarah+Palmer&background=0f766e&color=ffffff&size=150', 12, 4.9),
(2, 5, 'Neurologist', '555-0102', 'https://ui-avatars.com/api/?name=Michael+Chen&background=0f766e&color=ffffff&size=150', 8, 4.7),
(3, 6, 'Pediatrician', '555-0103', 'https://ui-avatars.com/api/?name=Priya+Sharma&background=0f766e&color=ffffff&size=150', 15, 5.0),
(4, 7, 'Orthopedic', '555-0104', 'https://ui-avatars.com/api/?name=David+Wilson&background=0f766e&color=ffffff&size=150', 10, 4.6),
(5, 8, 'Dermatologist', '555-0105', 'https://ui-avatars.com/api/?name=Elena+Rodriguez&background=0f766e&color=ffffff&size=150', 6, 4.8),
(6, 9, 'General Physician', '555-0106', 'https://ui-avatars.com/api/?name=James+Bennett&background=0f766e&color=ffffff&size=150', 20, 4.9);

-- Insert Appointments
INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES 
(1, 1, '2026-03-25', '10:00:00', 'Chest pain and shortness of breath', 'ACCEPTED'),
(2, 3, '2026-03-26', '14:30:00', 'Routine checkup for 5yo child', 'PENDING'),
(3, 5, '2026-03-28', '09:15:00', 'Skin rash consultation', 'ACCEPTED'),
(1, 2, '2026-03-29', '11:00:00', 'Frequent migraines', 'PENDING'),
(2, 6, '2026-04-02', '16:00:00', 'Annual physical exam', 'REJECTED');
