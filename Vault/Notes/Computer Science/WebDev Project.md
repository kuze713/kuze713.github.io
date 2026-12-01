
# Project Idea Submission Report

**Proposed Title:** Academic Class Scheduling, Dynamic Rescheduling & Outcome-Tracking System

## 1. Executive Summary

Academic terms frequently suffer from unplanned disruptions—such as sudden vacations, strikes (_andolon_), teacher absences, and student-requested postponements—causing unequal class counts and syllabus drift across sections. This project proposes a **role-based web platform** that automates timetable management, enforces structured cancellation and rescheduling workflows, and tracks weekly topic, Course Outcome (CO), and Program Outcome (PO) completion so that all sections maintain academic parity throughout a 14-week semester.

## 2. Problem Statement

In a multi-section university department (180+ students per series divided into Sections A, B, and C, and Subsections A1–C2), missed classes quickly create scheduling conflicts and uneven syllabus coverage:

- **Unpredictable Disruptions:** Uncertain holidays, strikes (_andolon_), faculty emergencies, and student-initiated cancellation requests disrupt weekly routines.
- **Section & Subsection Parity Gaps:** When one section misses a theory class or sessional lab, manually finding a clash-free room and time slot across 60-student theory cohorts and 30-student lab cohorts is error-prone.
- **Lack of Formal Approval & Verification:** Ad-hoc cancellations via messaging apps create confusion, and there is no structured verification confirming that weekly syllabus topics, COs, and POs were actually delivered.
- **Limited Visibility:** Department heads lack consolidated real-time updates on missed classes, makeup sessions, and overall course completion.

## 3. Proposed Solution & Core Objectives

The system provides a centralized, constraint-aware timetable and academic progress tracker with three primary objectives:

1. **Maintain Section Parity:** Ensure every section (A, B, C) and subsection (A1–C2) receives the required weekly classes and covers identical syllabus topics each week across a **14-week** semester.
2. **Streamline Rescheduling & Extra Classes:** Offer both rule-based **auto-rescheduling** (prioritizing pulling future classes forward to keep full-day schedules cohesive) and **manual free-slot booking** without teacher, room, or cohort clashes.
3. **Ensure Accountability & Outcome Governance:** Require formal teacher approval for CR requests, CR confirmation for teacher-marked weekly topic completions, and automated email reporting to the Department Head.

## 4. Academic Rules & System Constraints

The scheduling engine operates under the following institutional parameters:

| **Parameter**                | **Rule / Specification**                                                                                                                                                                                                                                                                                                                                   |
| ---------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Semester Duration**        | 14 weeks per term                                                                                                                                                                                                                                                                                                                                          |
| **Daily Class Limit**        | Maximum **5 slots per day** (1 theory slot = **50 minutes**)                                                                                                                                                                                                                                                                                               |
| **Sessional Lab Block**      | **3 consecutive slots (2.5 hours)** continuous                                                                                                                                                                                                                                                                                                             |
| **Theory Course Load**       | Minimum **3 theory classes per week** (60 students per section)                                                                                                                                                                                                                                                                                            |
| **1.5-Credit Lab Load**      | **1 lab session per week** (30 students per subsection)                                                                                                                                                                                                                                                                                                    |
| **0.75-Credit Lab Load**     | **1 lab session every 2 weeks** (30 students per subsection)                                                                                                                                                                                                                                                                                               |
| **Faculty Workload**         | **3 working days per week** per teacher                                                                                                                                                                                                                                                                                                                    |
| **Student Cohort Structure** | **180+ students** per series divided into 3 sections (60 each) and 6 subsections (30 each):<br><br>• **Section A:** `03001–03060` (**A1:** `03001–03030`, **A2:** `03031–03060`)<br><br>• **Section B:** `03061–03120` (**B1:** `03061–03090`, **B2:** `03091–03120`)<br><br>• **Section C:** `03121–03180` (**C1:** `03121–03150`, **C2:** `03151–03180`) |

## 5. Key Functional Features

### A. Unified Daily Home Dashboard

- Displays the current day's complete class and lab routine across time slots and rooms.
- **Dynamic Filtering:** Users can filter classes by **Teacher (Name/Code)**, **Series (e.g., 23, 24, 25)**, **Section (A, B, C)**, or **Subsection (A1–C2)**.
- **Personalized Role Views:** Logged-in users automatically see their relevant view (e.g., a student in **B1** sees only Section B theory classes and Subsection B1 lab sessions).

### B. Intelligent Cancellation & Rescheduling Workflows

- **Categorized Disruption Tracking:** Logs cancellations under _Uncertain Vacation_, _Teacher Cancellation_, _Strike (Andolon)_, or _CR-Requested Cancellation_.
- **Dual Rescheduling Modes:** When cancelling a class or lab, a teacher can choose **Manual Reschedule** (picking an open slot and room) or **Auto-Reschedule**.
- **Pull-Forward Priority Rule:** Auto-rescheduling prioritizes moving a class/lab from future days into the vacated schedule when doing so consolidates classes into a single active day rather than leaving fragmented single-class days.
- **Interactive Extra Class Booking:** Teachers can click directly on clash-free slots in their timetable grid to schedule extra makeup classes.
- **Two-Step CR Request Approval:** Class Representatives (CRs) cannot directly cancel or move sessions; they submit a formal request (for classes, class tests, quizzes, or lab finals) that takes effect only upon the course teacher's approval.

### C. Syllabus, Topic & PO/CO Verification

- Schedulers map each 14-week course to weekly syllabus topics alongside **Course Outcomes (COs)** and **Program Outcomes (POs)**.
- **Dual-Signoff Completion:** When a teacher marks a weekly topic complete, the respective CR receives a verification prompt; the topic (and its associated CO/PO progress) is marked complete only after CR confirmation.

## 6. Role-Based Access Control (RBAC) Matrix

|**Role**|**Core Permissions & Responsibilities**|
|---|---|
|**Admin**|Full system access, user management, global settings, and override controls.|
|**Scheduler**|Create/update/delete courses (14-week duration), syllabus content, and CO/PO mappings; assign teachers to courses; assign user roles (CR, Teacher, Scheduler); allocate 50-min theory slots and 2.5-hr lab slots with room numbers.|
|**Teacher**|View assigned routine; cancel classes/labs (Manual or Auto-Reschedule); click free slots to add extra classes; approve/reject CR requests; check off weekly topics and overall course completion.|
|**Class Representative (CR)**|Submit requests to cancel or reschedule classes, class tests, quizzes, or lab finals; review and confirm weekly topic completions marked by teachers.|
|**Department Head**|Receive automated email notifications for all cancellations, reschedules, extra classes, and weekly topic / CO / PO / course completions.|
|**Student**|Read-only viewer filtered automatically to their assigned series, section, and subsection.|

## 7. Proposed Technology Stack

- **Frontend:** React / Next.js with Tailwind CSS for responsive timetable grids, role-specific dashboards, and instant multi-criteria filtering.
- **Backend API:** Node.js (NestJS/Express) or Python (FastAPI) implementing role-based authorization and scheduling validation rules.
- **Database:** PostgreSQL with transactional integrity to prevent double-booking of rooms, teachers, or student subsections.
- **Scheduling Engine:** Rule-based constraint solver (with optional Google OR-Tools CP-SAT integration) to enforce daily slot limits, 3-day teacher availability, and 2.5-hour contiguous lab blocks.
- **Notification Service:** Asynchronous background worker + SMTP/Email API for automated Department Head email digests and alerts.

## 8. Expected Outcomes & Impact

- **Zero Timetable Clashes:** Automated validation prevents overlapping room, teacher, or subsection assignments during rescheduling.
- **Equitable Learning Across Sections:** Transparent tracking ensures Sections A, B, and C stay synchronized in both contact hours and syllabus outcomes despite unplanned closures.
- **Reduced Administrative Overhead:** Replaces informal manual coordination among schedulers, teachers, CRs, and the Department Head with a single auditable platform.

## 9. Known Limitations & Mitigation Strategies

- **High Schedule Density (Zero Free Slots):** Because teachers work 3 days/week and labs require 3 consecutive slots in specialized rooms, severe disruptions (e.g., multi-day strikes) may leave no conflict-free slots within standard hours. _Mitigation:_ Flag conflicts clearly and allow designated makeup windows or manual scheduler overrides.
- **Verification Bottlenecks:** Delays in CR confirmation of weekly topics could lag progress metrics. _Mitigation:_ Send automated reminders and allow scheduler/admin escalation if a review remains pending beyond a set window.
- **Roster Exceptions:** Students repeating courses or transferring sections may fall outside strict roll-number blocks (`03001–03180`). _Mitigation:_ Use roll ranges for initial bulk assignment while supporting individual student-to-subsection overrides.


