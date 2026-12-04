# 🏦 Credit Risk & Loan Default Analysis (Retail & SME Portfolio)

An end-to-end banking risk analytics project analyzing **25,000 retail and SME loan records** to quantify borrower default risk, track cohort delinquency trends, and estimate Expected Credit Loss (ECL) under IFRS 9 guidelines.

---

## 🎯 Business Problem
Financial institutions face significant capital erosion when borrower credit quality deteriorates unnoticed. The objective of this project is to:
1. Identify high-risk borrower segments across retail and SME loan portfolios.
2. Calculate regulatory credit risk parameters (**PD, EAD, LGD, and ECL**).
3. Track loan performance over time using **Vintage Curve Analysis** and **IFRS 9 Risk Staging**.
4. Provide risk managers with an executive-level view of **Gross NPA** and portfolio exposure.

---

## 🛠️ Tech Stack & Architecture
* **Python (Pandas, NumPy):** Data cleaning, missing value treatment, feature engineering (DTI ratio, credit utilization, delinquency flags), and risk parameter modeling.
* **MySQL:** Relational querying, cohort-based **Vintage Curve Analysis**, and **IFRS 9 Staging** (Stage 1, Stage 2, Stage 3 classification).
* **Power BI:** Interactive executive dashboard built on a custom SVG template for tracking Gross NPA, Expected Credit Loss, and segment-wise risk exposure.

---

## 📊 Key Risk Metrics & Methodology

### 1. Core Credit Risk Parameters (Python)
* **Probability of Default (PD):** Estimated likelihood of borrower default based on historical delinquency, credit score, and debt-to-income ratios.
* **Exposure at Default (EAD):** Total outstanding principal exposed at the time of potential default.
* **Loss Given Default (LGD):** Percentage of exposure expected to be lost post-recovery/collateral valuation.
* **Expected Credit Loss (ECL):** Calculated as `ECL = PD × EAD × LGD`.

### 2. SQL Portfolio & Regulatory Analysis (MySQL)
* **IFRS 9 Staging:**
  * **Stage 1 (Performing):** 0–30 DPD (Days Past Due) — 12-month ECL calculated.
  * **Stage 2 (Underperforming):** 31–89 DPD — Significant increase in credit risk; Lifetime ECL calculated.
  * **Stage 3 (Non-Performing / NPA):** 90+ DPD — Credit-impaired assets; Lifetime ECL calculated.
* **Vintage Analysis:** Grouped loans by origination quarter/month to monitor cumulative default rates as loans mature.

---

## 💡 Key Analytical Insights
* **High-Risk Segments:** SME loans with high debt-to-income ratios and low collateral coverage contributed disproportionately to Stage 3 (NPA) balances.
* **Early Warning Indicators:** Borrowers transitioning from Stage 1 to Stage 2 (31–60 DPD) showed the steepest spike in cumulative default probability within the first 6 months of origination.
* **Capital Allocation:** Segmenting ECL by loan grade and region helps prioritize collections and tighten underwriting thresholds for high-LGD segments.

---

## 📂 Repository Structure
```text
├── data/                   # Raw & processed loan portfolio datasets (25,000 records)
├── notebooks/              # Python scripts for EDA, feature engineering & PD/LGD/EAD modeling
├── sql/                    # MySQL queries for IFRS 9 staging & vintage curve analysis
├── dashboard/              # Power BI (.pbix) file & custom SVG background templates
└── README.md               # Project documentation
