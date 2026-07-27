erDiagram

    EmployeeRole {
        string STAFF
        string MANAGER
        string ADMIN
    }

    AttendanceType {
        string CLOCK_IN
        string CLOCK_OUT
    }

    AttendanceStatus {
        string PENDING
        string APPROVED
        string REJECTED
        string CORRECTED
    }

    FraudType {
        string BUDDY_PUNCHING
        string DEVICE_MISMATCH
        string REPLAY
        string LOW_GPS_ACCURACY
        string MOCK_LOCATION
        string GEOFENCE_VIOLATION
        string BRUTE_FORCE
        string ACCOUNT_LOCKED
    }

    Branch {
        String id PK
        String code 
        String name 
        String address 
        String phone 
        Float latitude 
        Float longitude 
        Float maxRadius 
        Boolean isActive 
        Json openingHours 
        DateTime createdAt 
        DateTime updatedAt 
    }

    Employee {
        String id PK
        String name 
        String whatsapp 
        String pin 
        EmployeeRole role 
        String deviceId 
        Boolean isActive 
        Boolean isGlobalAccess 
        Int failedAttempts 
        DateTime lockedUntil 
        Int mismatchCount 
        DateTime lastMismatchAt 
        DateTime suspendedUntil 
        DateTime lastFraudAt 
        DateTime createdAt 
        DateTime updatedAt 
    }

    EmployeeAccess {
        String id PK
        DateTime createdAt 
    }

    Attendance {
        String id PK
        AttendanceType type 
        DateTime timestamp 
        String photoUrl 
        Float latitude 
        Float longitude 
        Float gpsAccuracy 
        Boolean isMockLocation 
        String deviceId 
        String nonce 
        AttendanceStatus status 
        String notes 
        DateTime createdAt 
    }

    AuditLog {
        String id PK
        String branchId FK
        String attendanceId FK
        FraudType fraudType 
        DateTime timestamp 
        Json details 
        String ipAddress 
        Boolean resolved 
        DateTime resolvedAt 
        String resolvedBy 
        String resolutionNotes 
        DateTime createdAt 
    }

    LoginAttempt {
        String id PK
        String ipAddress 
        Boolean success 
        DateTime attemptedAt 
    }

    Settings {
        String id PK
        String adminName 
        Float defaultGeofenceRadius 
        Float gpsAccuracyThreshold 
        Boolean rejectMockLocation 
        Int maxPhotoBytes 
        Boolean maintenanceMode 
        Int maxLoginAttempts 
        Int lockoutDurationMs 
        Int maxDeviceMismatches 
        Int mismatchWindowMs 
        Int mismatchSuspendMs 
        Boolean nonceDisabled 
        DateTime updatedAt 
    }

    Employee }o--|| Branch : "branch"
    Employee |o--|| EmployeeRole : "enum:role"
    EmployeeAccess }o--|| Employee : "employee"
    EmployeeAccess }o--|| Branch : "branch"
    Attendance }o--|| Branch : "branch"
    Attendance }o--|| Employee : "employee"
    Attendance |o--|| AttendanceType : "enum:type"
    Attendance |o--|| AttendanceStatus : "enum:status"
    AuditLog }o--o| Employee : "employee"
    AuditLog |o--|| FraudType : "enum:fraudType"
    LoginAttempt }o--o| Employee : "employee"