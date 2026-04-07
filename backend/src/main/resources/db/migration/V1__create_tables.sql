-- Time slots that the doctor makes available for booking
CREATE TABLE time_slots (
    id BIGSERIAL PRIMARY KEY,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    is_booked BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Appointments booked by patients
CREATE TABLE appointments (
    id BIGSERIAL PRIMARY KEY,
    time_slot_id BIGINT NOT NULL UNIQUE REFERENCES time_slots(id),
    patient_name VARCHAR(255) NOT NULL,
    email VARCHAR(20) NOT NULL,
    notes VARCHAR(500),
    confirmation_code VARCHAR(8) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Index for looking up appointments by confirmation code
CREATE INDEX idx_appointments_confirmation_code ON appointments(confirmation_code);

-- Index for finding available time slots
CREATE INDEX idx_time_slots_available ON time_slots(start_time) WHERE is_booked = FALSE;
