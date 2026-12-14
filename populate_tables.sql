USE smart_home_hub;

-- populate parent tables
INSERT INTO CUSTOMER (CID, NAME, ADDRESS, EMAIL, STATUS) VALUES
(1, 'Alice Johnson', '120 Oak St, Summit, NJ', 'alice.johnson@email.com', 'Active'),
(2, 'Bob Smith', '45 Maple Ave, Newark, NJ', 'bob.smith@email.com', 'Active'),
(3, 'Carol Davis', '88 Pine Rd, Morristown, NJ', 'carol.davis@email.com', 'Active'),
(4, 'David Lee', '310 Cedar Ln, Hoboken, NJ', 'david.lee@email.com', 'Inactive'),
(5, 'Eva Martinez', '72 Birch Blvd, Jersey City, NJ', 'eva.martinez@email.com', 'Suspended');

INSERT INTO PLAN (PID, PNAME, COST) VALUES
(1, 'Basic', 9.99),
(2, 'Premium', 19.99),
(3, 'SecurityPlus', 29.99);

-- populate first level reference tables
INSERT INTO HUB (HID, LOCATION, `DATE`, PID, CID) VALUES
(1, 'Main Residence', '2025-01-15', 3, 1),
(2, 'Vacation Cabin', '2025-06-10', 2, 1),
(3, 'Downtown Condo', '2025-03-22', 3, 2),
(4, 'Suburban Home', '2025-08-05', 2, 3),
(5, 'Studio Apartment', '2025-09-12', 1, 4),
(6, 'Townhouse', '2025-11-01', 1, 5);

-- populate second tier reference tables
INSERT INTO DEVICE (DID, STATUS, CATEGORY, DEVNAME, HID) VALUES
(1, 'Online', 'Security', 'Front Door Camera', 1),
(2, 'Online', 'Security', 'Front Door Lock', 1),
(3, 'Online', 'Climate', 'Living Room Thermostat', 1),
(4, 'Online', 'Lighting', 'Living Room Smart Light', 1),
(5, 'Offline', 'Security', 'Cabin Driveway Camera', 2),
(6, 'Online', 'Climate', 'Cabin Smart Thermostat', 2),
(7, 'Online', 'Security', 'Condo Entry Lock', 3),
(8, 'Online', 'Security', 'Condo Hallway Camera', 3),
(9, 'Online', 'Energy', 'Condo Smart Plug', 3),
(10, 'Online', 'Lighting', 'Patio Floodlight', 4),
(11, 'Offline', 'Climate', 'Bedroom Thermostat', 4),
(12, 'Online', 'Security', 'Garage Door Lock', 5);

INSERT INTO RULE (RID, RNAME, HID) VALUES
(1, 'Night Security Mode', 1),
(2, 'Morning Warmup', 1),
(3, 'Cabin Freeze Alert', 2),
(4, 'Condo Away Mode', 3),
(5, 'Patio Motion Light', 4),
(6, 'Bedroom Eco Sleep', 4);

-- populate third tier reference tables
INSERT INTO S_CAMERA (SCID, RESOLUTION, VIEWFIELD) VALUES
(1, '4K UHD', 160.00),
(5, '1080p HD', 130.50),
(8, '2K QHD', 145.00);

INSERT INTO S_LOCK (SLID, LOCKTYPE, BATTERYLEVEL) VALUES
(2, 'Deadbolt', 85),
(7, 'Keypad', 62),
(12, 'Biometric', 94);

INSERT INTO THERMOSTAT (THID, MINTEMP, MAXTEMP) VALUES
(3, 62.00, 76.00),
(6, 50.00, 72.00),
(11, 60.00, 74.00);

INSERT INTO ACTION (AID, ACTIONTYPE, DID) VALUES
(1, 'Lock Door', 2),
(2, 'Turn Off Light', 4),
(3, 'Start Recording', 1),
(4, 'Set Temperature 70F', 3),
(5, 'Set Temperature 60F', 6),
(6, 'Lock Door', 7),
(7, 'Turn On Light', 10),
(8, 'Set Temperature 65F', 11);

INSERT INTO `TRIGGER` (TID, `CONDITION`, DID) VALUES
(1, 'Time is 10:00 PM', 2),
(2, 'Motion Detected', 1),
(3, 'Time is 7:00 AM', 3),
(4, 'Temperature Below 45F', 6),
(5, 'Door Unlocked', 7),
(6, 'Motion Detected After Sunset', 10),
(7, 'Time is 10:30 PM', 11);

INSERT INTO READING (READID, DID, READSTATUS, VALUE) VALUES
(1, 1, 'Motion', 1.00),
(2, 1, 'Motion', 0.00),
(1, 2, 'Battery', 85.00),
(1, 3, 'Temperature', 68.50),
(2, 3, 'Temperature', 70.00),
(3, 3, 'Humidity', 42.00),
(1, 6, 'Temperature', 52.00),
(2, 6, 'Temperature', 44.50),
(1, 7, 'Battery', 62.00),
(1, 9, 'Power Watts', 145.25),
(2, 9, 'Power Watts', 12.80),
(3, 9, 'Power Watts', 210.00),
(1, 11, 'Temperature', 65.00),
(1, 12, 'Battery', 94.00);

INSERT INTO EVENT (EID, DID, TIMESTAMP, DESCRIPTION) VALUES
(1, 1, '2026-10-05 08:15:00', 'Motion detected at front porch'),
(2, 1, '2026-10-19 22:04:12', 'Person detected near entrance'),
(3, 1, '2026-11-03 18:45:00', 'Package delivery detected'),
(4, 1, '2026-12-01 23:10:05', 'Night recording triggered'),
(1, 2, '2026-10-12 07:30:00', 'Front door unlocked via app'),
(2, 2, '2026-11-15 22:00:00', 'Front door auto-locked'),
(3, 2, '2026-12-02 19:20:00', 'Front door unlocked manually'),
(1, 3, '2026-10-20 07:00:00', 'Morning heating schedule started'),
(2, 3, '2026-11-18 23:00:00', 'Eco mode activated'),
(3, 3, '2026-12-05 06:55:00', 'Target temperature reached'),
(1, 4, '2026-10-25 22:00:05', 'Living room lights turned off'),
(2, 4, '2026-11-28 17:30:00', 'Living room lights dimmed to 50%'),
(1, 5, '2026-10-14 14:10:00', 'Vehicle detected in driveway'),
(2, 5, '2026-11-09 03:22:00', 'Camera went offline'),
(1, 6, '2026-11-20 04:00:00', 'Freeze protection heating triggered'),
(2, 6, '2026-12-04 09:00:00', 'Cabin temperature stabilized'),
(1, 7, '2026-10-30 18:05:00', 'Condo door unlocked with PIN'),
(2, 7, '2026-12-06 08:12:00', 'Condo door locked automatically'),
(1, 8, '2026-11-11 12:30:00', 'Hallway motion alert'),
(2, 8, '2026-12-07 20:45:00', 'Hallway camera clip saved'),
(1, 9, '2026-10-28 16:00:00', 'High wattage spike detected'),
(2, 9, '2026-12-08 01:00:00', 'Smart plug powered off on schedule'),
(1, 10, '2026-11-22 19:15:00', 'Patio floodlight turned on by motion'),
(1, 11, '2026-11-30 21:00:00', 'Thermostat lost Wi-Fi connection'),
(1, 12, '2026-12-09 07:45:00', 'Garage door unlocked via fingerprint');

-- populate many-to-many tables
INSERT INTO EXECUTES (AID, RID) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 2),
(5, 3),
(6, 4),
(7, 5),
(8, 6);

INSERT INTO IS_ACTIVATED_BY (TID, RID) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 4),
(6, 5),
(7, 6);