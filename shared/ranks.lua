-----------------------------------------------------------
-- EMS Rank System
-- Matches qbx_core ambulance job grades
-----------------------------------------------------------

Ranks = {}

Ranks.List = {
    [0] = {
        name = 'recruit',
        label = 'Recruit',
        salary = 50,
        permissions = {
            billing = false,
            mdt_access = true,
            mdt_edit = false,
            pharmacy_access = false,
            staff_management = false,
            boss_menu = false,
            storage_main = true,
            storage_pharmacy = false,
            storage_evidence = false,
            storage_personal = true,
        },
    },
    [1] = {
        name = 'paramedic',
        label = 'Paramedic',
        salary = 75,
        permissions = {
            billing = true,
            mdt_access = true,
            mdt_edit = false,
            pharmacy_access = true,
            staff_management = false,
            boss_menu = false,
            storage_main = true,
            storage_pharmacy = true,
            storage_evidence = false,
            storage_personal = true,
        },
    },
    [2] = {
        name = 'doctor',
        label = 'Doctor',
        salary = 100,
        permissions = {
            billing = true,
            mdt_access = true,
            mdt_edit = true,
            pharmacy_access = true,
            staff_management = false,
            boss_menu = false,
            storage_main = true,
            storage_pharmacy = true,
            storage_evidence = true,
            storage_personal = true,
        },
    },
    [3] = {
        name = 'surgeon',
        label = 'Surgeon',
        salary = 125,
        permissions = {
            billing = true,
            mdt_access = true,
            mdt_edit = true,
            pharmacy_access = true,
            staff_management = true,
            boss_menu = false,
            storage_main = true,
            storage_pharmacy = true,
            storage_evidence = true,
            storage_personal = true,
        },
    },
    [4] = {
        name = 'chief',
        label = 'Chief',
        salary = 150,
        permissions = {
            billing = true,
            mdt_access = true,
            mdt_edit = true,
            pharmacy_access = true,
            staff_management = true,
            boss_menu = true,
            storage_main = true,
            storage_pharmacy = true,
            storage_evidence = true,
            storage_personal = true,
        },
    },
}

-----------------------------------------------------------
-- Helper: Get rank data by grade
-----------------------------------------------------------
function Ranks.GetByGrade(grade)
    return Ranks.List[grade] or Ranks.List[0]
end

-----------------------------------------------------------
-- Helper: Check permission
-----------------------------------------------------------
function Ranks.HasPermission(grade, permission)
    local rank = Ranks.GetByGrade(grade)
    if not rank or not rank.permissions then return false end
    return rank.permissions[permission] == true
end

-----------------------------------------------------------
-- Helper: Get rank label
-----------------------------------------------------------
function Ranks.GetLabel(grade)
    local rank = Ranks.GetByGrade(grade)
    return rank and rank.label or 'Unknown'
end

-----------------------------------------------------------
-- Helper: Get max grade
-----------------------------------------------------------
function Ranks.GetMaxGrade()
    local max = 0
    for grade, _ in pairs(Ranks.List) do
        if grade > max then max = grade end
    end
    return max
end
