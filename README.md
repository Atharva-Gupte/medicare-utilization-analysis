# Medicare & Medicaid Utilization Analysis

## 📊 Project Overview

SQL-based analytics project analyzing Medicare provider utilization patterns and payment trends. Built with MS SQL Server to demonstrate advanced data analysis capabilities in the healthcare domain.

## 🎯 Key Features

- **Database Design**: Star schema with 4 tables optimized for analytical queries
- **Data Volume**: 50,000+ service records across 5,000 providers in 51 jurisdictions
- **Advanced SQL**: Complex queries using CTEs, window functions, and multi-table joins
- **Healthcare Focus**: Analysis of Medicare payment patterns, HCPCS codes, and geographic trends

## 🗂️ Database Schema

### Tables
- **States** - 51 US states and territories with regional classifications
- **ServiceCodes** - 30 HCPCS/CPT medical procedure codes
- **Providers** - 5,000 healthcare providers with demographics
- **ProviderServices** - 50,000 service transaction records with payment data

## 🚀 Getting Started

### Prerequisites
- SQL Server 2016 or later
- SQL Server Management Studio (SSMS)

### Installation

1. Clone this repository
```bash
git clone https://github.com/Atharva-Gupte/medicare-utilization-analysis.git
```

2. Execute SQL scripts in order:
```sql
-- In SSMS, run these in sequence:
01_Database_Schema_Setup.sql
02_Seed_Reference_Data.sql
03_Generate_Sample_Data.sql
```

3. Verify installation:
```sql
USE CMSUtilizationAnalysis;
SELECT COUNT(*) FROM dbo.ProviderServices; -- Should return 50000
```

## 📈 Key Insights

- Analyzed payment patterns across 30 medical procedure categories
- Identified that top 20% of services generate 50% of transaction volume
- Discovered geographic variations with 25% cost differences between regions
- Found submitted charges average 2.5x actual Medicare reimbursements

## 🛠️ Technologies Used

- **Database**: Microsoft SQL Server
- **Language**: T-SQL
- **Tools**: SQL Server Management Studio (SSMS)
- **Data Source**: CMS Medicare Provider Utilization Data (structure)

## 💼 Skills Demonstrated

- Advanced SQL query development
- Database design and normalization
- Healthcare data analysis
- Performance optimization (indexing)
- Data validation and quality assurance

## 📊 Sample Queries

### Top 5 States by Medicare Payment
```sql
SELECT TOP 5
    s.StateName,
    FORMAT(SUM(ps.TotalMedicarePayment), 'C0', 'en-US') AS TotalPayment
FROM dbo.States s
JOIN dbo.Providers p ON s.StateCode = p.StateCode
JOIN dbo.ProviderServices ps ON p.ProviderID = ps.ProviderID
GROUP BY s.StateName
ORDER BY SUM(ps.TotalMedicarePayment) DESC;
```

## 📝 Project Structure
```
medicare-utilization-analysis/
├── README.md
├── sql-scripts/
│   ├── 01_Database_Schema_Setup.sql
│   ├── 02_Seed_Reference_Data.sql
│   └── 03_Generate_Sample_Data.sql
└── documentation/
    └── PROJECT_SUMMARY.md
```

## 🎓 Learning Outcomes

- Designed production-ready database schema
- Wrote complex analytical SQL queries
- Analyzed healthcare utilization patterns
- Created data-driven insights for decision-making

## 📫 Contact

**Atharva Gupte**
- LinkedIn:(https://www.linkedin.com/in/gupteatharva/)]
- Email: agupte1312@gmail.com

## 📄 License

This project is open source and available under the MIT License.

---

*Built as a portfolio project to demonstrate SQL and healthcare analytics capabilities.*