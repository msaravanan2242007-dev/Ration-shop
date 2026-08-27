# RationFlow System

Build a complete, modern, responsive, production-ready Ration Shop Management System using the MERN Stack (MongoDB, Express.js, React.js, Node.js).

=========================

PROJECT REQUIREMENTS

=========================

Tech Stack:

- Frontend: React.js, JavaScript, React Router, Axios, Context API / Redux Toolkit

- Backend: Node.js, Express.js

- Database: MongoDB Atlas with Mongoose

- Authentication: JWT + bcrypt

- File Upload: Multer

- Email: Nodemailer

- Charts: Recharts / Chart.js

- UI: Tailwind CSS / CSS

- Icons: React Icons

- Notifications: React Toastify

- Deployment Ready

- Clean Folder Structure

- Responsive Design

- Light & Dark Mode

==================================

FRONTEND REQUIREMENTS

==================================

Create a modern healthcare/government style UI.

Pages:

1. Splash Screen

2. Login

3. Register

4. Forgot Password

5. OTP Verification

6. Reset Password

7. Dashboard

8. Profile

9. User Management

10. Family Card Management

11. Beneficiary Management

12. Stock Management

13. Distribution Management

14. Employee Management

15. Reports

16. Notifications

17. Settings

18. Help & Support

19. About

20. 404 Page

Dashboard Features:

- Welcome Card

- Total Beneficiaries

- Total Family Cards

- Total Employees

- Available Stock

- Monthly Distribution

- Revenue Statistics

- Recent Activities

- Notifications

- Calendar

- Bar Chart

- Pie Chart

- Line Chart

- Quick Action Buttons

Navbar

- Search

- Notification

- Dark Mode Toggle

- User Profile

- Logout

Sidebar

- Dashboard

- Users

- Family Cards

- Beneficiaries

- Stock

- Distribution

- Employees

- Reports

- Notifications

- Settings

User Management

- Add User

- Edit User

- Delete User

- View User

- Search

- Filter

- Pagination

- Upload Profile Image

Family Card Module

- Add Family Card

- Edit Family Card

- Delete Family Card

- View Details

- White Card

- Green Card

- Yellow Card

- Priority Card

- Family Members

- Aadhaar Number

- Mobile Number

- Address

- QR Code Generation

Beneficiary Module

- Add Beneficiary

- Edit

- Delete

- Search

- Address

- Income

- Family Details

Stock Management

Rice

Sugar

Wheat

Dal

Oil

Salt

Kerosene

Features

- Add Stock

- Update Stock

- Delete Stock

- Low Stock Alert

- Expiry Alert

- Stock History

Distribution Module

- Monthly Distribution

- Verify Aadhaar

- Generate Token

- QR Scan

- Issue Ration

- Print Receipt

- Distribution History

Employee Module

- Add Employee

- Edit Employee

- Delete Employee

- Attendance

- Salary

- Leave

- Performance

Reports

- Daily Report

- Weekly Report

- Monthly Report

- Yearly Report

- Stock Report

- Beneficiary Report

- Employee Report

- Revenue Report

- Export PDF

- Export Excel

- Print

Notifications

- SMS Notification

- Email Notification

- Stock Alert

- Distribution Reminder

- Success Toast

- Error Toast

Settings

- Shop Details

- Logo Upload

- Language

- Theme

- Dark Mode

- Change Password

- Logout

Extra UI Features

- Responsive Design

- Smooth Animations

- Loading Spinner

- Skeleton Loader

- Confirmation Dialog

- Empty State

- Error Page

- Success Page

- Beautiful Cards

- Tables

- Search

- Filter

- Pagination

- Modern Government Dashboard UI

==================================

BACKEND REQUIREMENTS

==================================

Authentication

- Register

- Login

- Logout

- Forgot Password

- Reset Password

- JWT Authentication

- bcrypt Password Hashing

- Role Based Authorization

REST APIs

Authentication

POST /api/auth/register

POST /api/auth/login

POST /api/auth/logout

POST /api/auth/forgot-password

POST /api/auth/reset-password

Users

GET /api/users

GET /api/users/:id

POST /api/users

PUT /api/users/:id

DELETE /api/users/:id

Family Cards

GET /api/family-cards

POST /api/family-cards

PUT /api/family-cards/:id

DELETE /api/family-cards/:id

Beneficiaries

GET /api/beneficiaries

POST /api/beneficiaries

PUT /api/beneficiaries/:id

DELETE /api/beneficiaries/:id

Stock

GET /api/stocks

POST /api/stocks

PUT /api/stocks/:id

DELETE /api/stocks/:id

Distribution

GET /api/distributions

POST /api/distributions

PUT /api/distributions/:id

DELETE /api/distributions/:id

Employees

GET /api/employees

POST /api/employees

PUT /api/employees/:id

DELETE /api/employees/:id

Reports

GET /api/reports/daily

GET /api/reports/weekly

GET /api/reports/monthly

GET /api/reports/yearly

GET /api/reports/export/pdf

GET /api/reports/export/excel

Dashboard

GET /api/dashboard

Notifications

GET /api/notifications

POST /api/notifications

==================================

DATABASE (MongoDB)

==================================

Collections

Users

- Name

- Email

- Password

- Mobile

- Role

- Address

- Profile Image

FamilyCards

- Card Number

- Card Type

- Head Name

- Aadhaar Number

- Mobile

- Address

- Members

- QR Code

Beneficiaries

- Name

- Gender

- Age

- Aadhaar

- Mobile

- Address

- Income

Stocks

- Item Name

- Quantity

- Unit

- Price

- Supplier

- Expiry Date

Distributions

- Beneficiary

- Family Card

- Items

- Quantity

- Employee

- Date

- Receipt Number

Employees

- Name

- Designation

- Mobile

- Salary

- Attendance

Reports

- Daily

- Weekly

- Monthly

- Yearly

Notifications

- Title

- Message

- Status

- Date

==================================

USER ROLES

==================================

Admin

- Full Access

Employee

- Distribution

- Stock

- Reports

Beneficiary

- Login

- View Family Card

- Monthly Quota

- Distribution History

- Profile

==================================

OUTPUT

==================================

Generate a complete production-level MERN Stack Ration Shop Management System with clean architecture, reusable React components, protected routes, REST APIs, MongoDB integration, authentication, responsive UI, modern dashboard, charts, animations, error handling, validation, and well-structured frontend, backend, and database code ready for deployment.

This project was built with [Lovable](https://lovable.dev).

## Build with Lovable

Continue developing this project in the [Lovable editor](https://lovable.dev/projects/cc730884-ffd9-49f3-b687-f2a643b04870).

- **Ship faster**: describe what you want to build and Lovable handles the code.
- **Stay in sync**: every change made in Lovable is committed straight to this repository.
- **Full ownership**: this code is yours. Push to `main` on GitHub and your changes sync back into Lovable, ready for your next prompt.

## Development

Prefer working locally? You need Node.js and npm — [install with nvm](https://github.com/nvm-sh/nvm#installing-and-updating).

```sh
git clone <this-repository-url>
cd <repository-name>
npm i
npm run dev
```
