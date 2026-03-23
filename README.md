# 🏦 Banking DB Project — MVP Documentation  
**By Alper Emre Eren**  

---

## 📌 Requirements

### 🎯 Objective
The MVP (Minimum Viable Product) of the banking system aims to provide essential functionalities for managing customer accounts, transactions, and loans across multiple branches.

---

## 👤 1. Customer Management
- Create, update, and delete customer profiles  
- Store:
  - Name  
  - Date of birth  
  - Contact information  
  - Email address  

---

## 💳 2. Account Management
- Support multiple account types:
  - Savings  
  - Checking  
  - Business  
- Track:
  - Account balances  
  - Transaction history  
- Allow multiple accounts per customer  

---

## 🏢 3. Branch Management
- Store:
  - Branch name  
  - Address  
  - Contact numbers  
- Manage employees:
  - Roles (manager, teller, security, etc.)

---

## 💸 4. Transaction Handling
- Record:
  - Deposits  
  - Withdrawals  
  - Transfers  
- Ensure:
  - Secure logging  
  - Timestamps  
  - Descriptions  

---

## 🧾 5. Loan Services
- Loan application support:
  - Amount  
  - Type  
  - Interest rate  
  - Repayment terms  
- Link loans to customers  
- Manage application statuses  

---

## 🔐 6. Security and Access Control
- Role-based access control (RBAC)  
- Ensure:
  - Data integrity  
  - Confidentiality  

---

# 🧱 Entities and Relationships

## 📦 1. Entities
- **Customer** — Bank customer information  
- **Account** — Accounts linked to customers  
- **Branch** — Branch details  
- **Employee** — Employee information and roles  
- **Transaction** — Financial transactions  
- **Loan** — Loan details  
- **Address** — Physical addresses  
- **Card** — Cards linked to accounts  

---

## 🔗 2. Relationships
- **Customer ↔ Address**  
  - Many-to-Many (`CustomerAddr`)  

- **Employee ↔ Address**  
  - Many-to-Many (`EmpAddr`)  

- **Customer ↔ Account**  
  - Many-to-Many (`CustomerAccount`)  

- **Card → CustomerAccount**  
  - Many-to-One  

- **Branch ↔ Address**  
  - One-to-One  

- **Employee → Branch**  
  - Many-to-One  

- **Loan → Customer**  
  - Many-to-One  

- **Transaction → Account**  
  - Many-to-One  

---

# 🧪 Sample Use Cases

## 1. Customer Account Management
**Description:**  
Allow a customer to view all their linked accounts and balances.

**Steps:**
1. Customer logs in  
2. System retrieves accounts  
3. Customer views balances and recent transactions  

---

## 2. Transaction Processing
**Description:**  
Transfer between two accounts of the same customer.

**Steps:**
1. Select "Transfer"  
2. Enter amount and recipient  
3. System debits and credits accounts  
4. Transaction is logged  

---

## 3. Loan Application
**Description:**  
Apply for a personal loan.

**Steps:**
1. Navigate to "Loan Application"  
2. Enter loan details  
3. System checks eligibility  
4. Receive approval status  

---

## 4. Employee Management
**Description:**  
View employees in a branch.

**Steps:**
1. Manager opens dashboard  
2. Views employee list  
3. System shows roles and contact info  

---

## 5. Branch Performance Report
**Description:**  
Generate monthly transaction reports.

**Steps:**
1. Select "Generate Report"  
2. Choose date range and branch  
3. System calculates metrics  
4. Display report  

---

# ✅ Conclusion
The MVP banking system focuses on core features:
- Customer management  
- Accounts and transactions  
- Loan handling  
- Branch operations  

It provides a strong foundation for future expansion based on user needs and feedback.