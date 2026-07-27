# Graph Report - .  (2026-07-27)

## Corpus Check
- 159 files · ~471,190 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 541 nodes · 862 edges · 51 communities (32 shown, 19 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 66 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- [[_COMMUNITY_PWA Workbox Service Worker|PWA Workbox Service Worker]]
- [[_COMMUNITY_UI Skeletons + Access Pages|UI Skeletons + Access Pages]]
- [[_COMMUNITY_API Route Handlers|API Route Handlers]]
- [[_COMMUNITY_Dependencies Manifest|Dependencies Manifest]]
- [[_COMMUNITY_Attendance Test Flow|Attendance Test Flow]]
- [[_COMMUNITY_Theme + Branch Context|Theme + Branch Context]]
- [[_COMMUNITY_Thesis Scope + Multi-Layer Security|Thesis Scope + Multi-Layer Security]]
- [[_COMMUNITY_Rate Limiter|Rate Limiter]]
- [[_COMMUNITY_Attendance Clock API|Attendance Clock API]]
- [[_COMMUNITY_TypeScript Build Config|TypeScript Build Config]]
- [[_COMMUNITY_Workbox Cache Logic|Workbox Cache Logic]]
- [[_COMMUNITY_PWA Manifest Assets|PWA Manifest Assets]]
- [[_COMMUNITY_Attendance PWA Camera UI|Attendance PWA Camera UI]]
- [[_COMMUNITY_Fraud Test Script|Fraud Test Script]]
- [[_COMMUNITY_Fraud Detection Metrics (AuditLog)|Fraud Detection Metrics (AuditLog)]]
- [[_COMMUNITY_Super-Admin Attendance UI|Super-Admin Attendance UI]]
- [[_COMMUNITY_Realtime Fix Script|Realtime Fix Script]]
- [[_COMMUNITY_PIN Bcrypt Migration|PIN Bcrypt Migration]]
- [[_COMMUNITY_Team Hub Page|Team Hub Page]]
- [[_COMMUNITY_Settings Page|Settings Page]]
- [[_COMMUNITY_Voucher Form Modal|Voucher Form Modal]]
- [[_COMMUNITY_Branch Form Modal|Branch Form Modal]]
- [[_COMMUNITY_Session JWT Lib|Session JWT Lib]]
- [[_COMMUNITY_PIN Hash Lib|PIN Hash Lib]]
- [[_COMMUNITY_GetClientIP Lib|GetClientIP Lib]]
- [[_COMMUNITY_Fingerprint Lib|Fingerprint Lib]]
- [[_COMMUNITY_Management Session Lib|Management Session Lib]]
- [[_COMMUNITY_Supabase Admin Lib|Supabase Admin Lib]]
- [[_COMMUNITY_Audit Logger Lib|Audit Logger Lib]]
- [[_COMMUNITY_Prisma Client Singleton|Prisma Client Singleton]]
- [[_COMMUNITY_Super-Admin Dashboard UI|Super-Admin Dashboard UI]]
- [[_COMMUNITY_Admin Branches API|Admin Branches API]]
- [[_COMMUNITY_Admin Vouchers API|Admin Vouchers API]]
- [[_COMMUNITY_Admin Settings API|Admin Settings API]]
- [[_COMMUNITY_Admin Audit-Stats API|Admin Audit-Stats API]]
- [[_COMMUNITY_Prisma Schema ERD|Prisma Schema ERD]]
- [[_COMMUNITY_Docs DRAFT Bab 4|Docs DRAFT Bab 4]]
- [[_COMMUNITY_Migrations History|Migrations History]]
- [[_COMMUNITY_Seed Multibranch Script|Seed Multibranch Script]]

## God Nodes (most connected - your core abstractions)
1. `getManagementSession()` - 37 edges
2. `isSuperAdmin()` - 32 edges
3. `useSuperAdminSession()` - 19 edges
4. `a` - 18 edges
5. `getAllowedBranchIds()` - 16 edges
6. `compilerOptions` - 16 edges
7. `v` - 14 edges
8. `z()` - 14 edges
9. `runTests()` - 13 edges
10. `log()` - 12 edges

## Surprising Connections (you probably didn't know these)
- `Haversine Geofencing per branch` --semantically_similar_to--> `Haversine formula implementation`  [INFERRED] [semantically similar]
  md/analisis_tiknol.md → Docs/slide-lanjutan.md
- `Haversine Geofencing per branch` --semantically_similar_to--> `Geofencing Haversine + Clock-In flow`  [INFERRED] [semantically similar]
  md/analisis_tiknol.md → Docs/walkthrough.md.resolved
- `Branch-Based Access Control + Least Privilege` --semantically_similar_to--> `Least Privilege & data isolation rationale`  [INFERRED] [semantically similar]
  md/analisis_tiknol.md → Docs/DRAFT_BAB4_ANALISIS_KEBUTUHAN.md
- `Soft enforcement rationale (security vs usability)` --semantically_similar_to--> `Soft Enforcement on device mismatch (rationale)`  [INFERRED] [semantically similar]
  Docs/DRAFT_BAB4_FINAL.md → md/analisis_tiknol.md
- `Per-Branch Geofence hard enforcement` --semantically_similar_to--> `Geofencing Haversine + Clock-In flow`  [INFERRED] [semantically similar]
  md/arsitektur-recap.md → Docs/walkthrough.md.resolved

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **4-Layer Attendance Security Pipeline** — dokumentasi_sistem_akhir_multi_layer_attendance_security, md_arsitektur_recap_device_fingerprinting, md_arsitektur_recap_geofencing, dokumentasi_sistem_akhir_anti_replay_nonce, dokumentasi_sistem_akhir_audit_log [INFERRED 0.95]
- **Fraud Evaluation Metrics (Detection/FPR/SUS/Load)** — docs_uji_sistem_detection_rate_metric, docs_uji_sistem_false_positive_rate_metric, docs_uji_sistem_sus_score_metric, docs_uji_sistem_jmeter_load_test, docs_slide_lanjutan_detection_rate_result [INFERRED 0.85]
- **Session & RBAC Auth Layers** — md_analisis_tiknol_staff_session, md_analisis_tiknol_super_admin_session, dokumentasi_sistem_akhir_middleware_gate, md_analisis_tiknol_branch_access_control, dokumentasi_sistem_akhir_rbac_matrix [INFERRED 0.85]

## Communities (51 total, 19 thin omitted)

### Community 0 - "PWA Workbox Service Worker"
Cohesion: 0.06
Nodes (23): a, b(), constructor(), deleteCacheAndMetadata(), et, F, G, get() (+15 more)

### Community 1 - "UI Skeletons + Access Pages"
Cohesion: 0.05
Nodes (31): AccessDenied(), FormSkeleton(), SuperAdminMobileNav(), SessionContextValue, SuperAdminSession, SuperAdminSessionContext, SuperAdminSessionProvider(), useSuperAdminSession() (+23 more)

### Community 2 - "API Route Handlers"
Cohesion: 0.10
Nodes (32): PATCH(), GET(), GET(), DELETE(), PUT(), GET(), POST(), DELETE() (+24 more)

### Community 3 - "Dependencies Manifest"
Cohesion: 0.04
Nodes (45): dependencies, bcryptjs, clsx, driver.js, @fingerprintjs/fingerprintjs, framer-motion, jose, lucide-react (+37 more)

### Community 4 - "Attendance Test Flow"
Cohesion: 0.20
Nodes (28): C, log(), prisma, runTests(), setupTestStaff(), testAdminAttendance(), testAttendanceStatus(), testClockIn() (+20 more)

### Community 5 - "Theme + Branch Context"
Cohesion: 0.09
Nodes (19): ThemeProvider(), ThemeToggle(), Branch, BranchContext, BranchContextType, BranchProvider(), LocationStatus, useBranch() (+11 more)

### Community 6 - "Thesis Scope + Multi-Layer Security"
Cohesion: 0.08
Nodes (29): Scope: Absensi + System Management only, Multi-Layer Security (implementative version), Soft enforcement rationale (security vs usability), UC-04/05 Clock-In/Out multi-layer use case, Unsigned session cookie security risk, Haversine formula implementation, Geofencing Haversine + Clock-In flow, Anti-Replay Nonce (unique constraint) (+21 more)

### Community 7 - "Rate Limiter"
Cohesion: 0.12
Nodes (20): ADMIN_CONFIG, ATTENDANCE_CONFIG, AUTH_CONFIG, checkRateLimit(), createRateLimitResponse(), DEFAULT_CONFIG, getClientIP(), getConfig() (+12 more)

### Community 8 - "Attendance Clock API"
Cohesion: 0.18
Nodes (12): ClockBody, getSettings(), POST(), getSettings(), POST(), writeAuditLog(), WriteAuditParams, getClientIp() (+4 more)

### Community 9 - "TypeScript Build Config"
Cohesion: 0.10
Nodes (19): compilerOptions, allowJs, esModuleInterop, incremental, isolatedModules, jsx, lib, module (+11 more)

### Community 11 - "PWA Manifest Assets"
Cohesion: 0.15
Nodes (12): background_color, categories, description, display, icons, name, orientation, screenshots (+4 more)

### Community 12 - "Attendance PWA Camera UI"
Cohesion: 0.24
Nodes (4): CameraCaptureProps, PWAInstallPrompt(), AttendanceStatus, getDeviceFingerprint()

### Community 13 - "Fraud Test Script"
Cohesion: 0.31
Nodes (9): BASE_BRANCH, cleanupAttendanceAndLogs(), ensureBranch(), ensureEmployee(), ensureSettings(), FraudResult, prisma, run() (+1 more)

### Community 14 - "Fraud Detection Metrics (AuditLog)"
Cohesion: 0.33
Nodes (6): Fraud log table gap (vs proposal), Detection Rate metric (fraud), Detection Rate result 100% (5/5 fraud), Detection Rate test plan (100% target >95%), AuditLog table + FraudType enum, FraudType enum (8 categories)

### Community 16 - "Realtime Fix Script"
Cohesion: 0.40
Nodes (3): { loadEnvConfig }, prisma, { PrismaClient }

### Community 18 - "PIN Bcrypt Migration"
Cohesion: 0.67
Nodes (3): isAlreadyHashed(), main(), prisma

### Community 22 - "Branch Form Modal"
Cohesion: 0.67
Nodes (3): Least Privilege & data isolation rationale, RBAC Matrix (STAFF/MANAGER/ADMIN), Branch-Based Access Control + Least Privilege

### Community 23 - "Session JWT Lib"
Cohesion: 0.67
Nodes (3): Payment stack inconsistency Duitku vs Midtrans, Midtrans SHA-512 webhook signature, Dual Payment Gateway (Midtrans + Duitku)

### Community 24 - "PIN Hash Lib"
Cohesion: 0.67
Nodes (3): SUS result 78.54 (Good), JMeter load test (10/25/50 threads), SUS usability score (target >=71)

### Community 25 - "GetClientIP Lib"
Cohesion: 1.00
Nodes (3): Voucher 7-layer validation, Voucher Prisma model (business context), UI Mockup: Voucher Management & CRUD System

## Ambiguous Edges - Review These
- `Middleware rate-limit + RBAC + branch gate` → `Next.js create-next-app scaffold`  [AMBIGUOUS]
  README.md · relation: conceptually_related_to

## Knowledge Gaps
- **154 isolated node(s):** `prisma`, `mockCookieStore`, `mockCookieStore`, `AttendanceRecord`, `Employee` (+149 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **What is the exact relationship between `Middleware rate-limit + RBAC + branch gate` and `Next.js create-next-app scaffold`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **Why does `prisma` connect `Dependencies Manifest` to `API Route Handlers`?**
  _High betweenness centrality (0.032) - this node is a cross-community bridge._
- **What connects `prisma`, `mockCookieStore`, `mockCookieStore` to the rest of the system?**
  _165 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `PWA Workbox Service Worker` be split into smaller, more focused modules?**
  _Cohesion score 0.055135135135135134 - nodes in this community are weakly interconnected._
- **Should `UI Skeletons + Access Pages` be split into smaller, more focused modules?**
  _Cohesion score 0.05493863237872589 - nodes in this community are weakly interconnected._
- **Should `API Route Handlers` be split into smaller, more focused modules?**
  _Cohesion score 0.09618874773139746 - nodes in this community are weakly interconnected._
- **Should `Dependencies Manifest` be split into smaller, more focused modules?**
  _Cohesion score 0.043478260869565216 - nodes in this community are weakly interconnected._