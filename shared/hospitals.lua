-----------------------------------------------------------
-- Hospital Locations & Configuration
-- Coordinates matched to kiiya Pillbox Hospital MLO
-----------------------------------------------------------

Hospitals = {}

Hospitals.Locations = {
    pillbox = {
        label = 'Pillbox Hill Medical Center',
        blip = {
            coords = vector3(-440.07, -349.57, 34.6),
            sprite = 61,
            color = 1,
            scale = 0.8,
        },
        reception = {
            coords = vector3(-434.83, -341.3, 34.61),
            heading = 78.87,
            npc = {
                model = 's_f_y_scrubs_01',
                coords = vector4(-434.83, -341.3, 34.61, 78.87),
                label = 'Hospital Reception',
            },
        },
        npc_doctor = {
            coords = vector4(-430.0, -325.0, 34.61, 113.0),
            model = 's_m_m_doctor_01',
            label = 'NPC Doctor',
        },
        beds = {
            { coords = vector3(-434.24, -312.22, 35.53), heading = 113.61, occupied = false },
        },
        icu = {
            { coords = vector3(-434.24, -312.22, 35.53), heading = 113.61, occupied = false },
        },
        surgery_room = {
            coords = vector3(-440.0, -310.0, 34.6),
            heading = 200.0,
            label = 'Surgery Room',
        },
        pharmacy = {
            coords = vector3(-432.05, -338.59, 34.6),
            heading = 77.0,
            npc = {
                model = 's_f_y_scrubs_01',
                coords = vector4(-432.05, -338.59, 34.6, 77.0),
                label = 'Pharmacy',
            },
        },
        morgue = {
            coords = vector3(275.73, -1361.46, 24.54),
            heading = 50.0,
            label = 'City Morgue',
            respawn = vector3(275.73, -1361.46, 24.54),
        },
        respawn = {
            coords = vector3(-435.88, -342.03, 35.34),
            heading = 78.87,
        },
        checkin = {
            coords = vector3(-435.88, -342.03, 35.34),
            label = 'Check In',
        },
    },
}

-----------------------------------------------------------
-- Respawn Locations
-----------------------------------------------------------
Hospitals.RespawnLocations = {
    {
        label = 'Pillbox Hill Medical Center',
        coords = vector3(-435.88, -342.03, 35.34),
        heading = 78.87,
    },
    {
        label = 'Paleto Bay Medical Center',
        coords = vector3(-247.76, 6331.23, 32.43),
        heading = 225.0,
    },
}

-----------------------------------------------------------
-- Morgue Location
-----------------------------------------------------------
Hospitals.Morgue = {
    coords = vector3(275.73, -1361.46, 24.54),
    heading = 50.0,
    label = 'City Morgue',
}
