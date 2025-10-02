# DVWA SQL Injection Attack Explanation

## Overview

This README explains the SQL Injection (SQLi) attack demonstrated in the `sql_injection.sh` script, targeting the Damn Vulnerable Web Application (DVWA). DVWA is a PHP/MySQL-based web app intentionally designed with security flaws for educational and testing purposes. The script automates a classic SQLi exploit on the "SQL Injection" vulnerability module, where user input (e.g., an ID parameter) is directly concatenated into a SQL query without sanitization.

**Key Details**:
- **Vulnerability Type**: SQL Injection (Error-based/Tautology)
- **Target Endpoint**: `http://localhost/DVWA/vulnerabilities/sqli/?id=<payload>&Submit=Submit`
- **Payload Used**: `1' OR '1'='1' --` (bypasses authentication and dumps all records)
- **Impact**: Extracts sensitive data like user IDs, first names, and surnames from the `users` table.
- **Prerequisites**: DVWA running on localhost (security level: Low), Apache2/MySQL active, default credentials (admin/password).
- **Date Created**: October 02, 2025
- **Warning**: This is for ethical hacking education only. Use in isolated environments (e.g., VMs) to avoid real harm.

The attack exploits poor input validation, allowing malicious SQL to alter query logic and expose the database.

## Attack Mechanics

### Background on SQL Injection
SQLi occurs when an attacker injects malicious SQL code into a query via unsanitized user input. In DVWA's low-security mode, the query resembles:
```sql
SELECT first_name, last_name FROM users WHERE user_id = '$id'
```
If `$id` is user-controlled (e.g., via GET parameter), an attacker can manipulate it.

### Payload Breakdown
- **Payload**: `1' OR '1'='1' --`
  - `1'`: Closes the string started by the query's `$id` wrapper (e.g., turns `'$id'` into `'1'`).
  - `OR '1'='1'`: A tautology (always true), making the WHERE clause return all rows: `WHERE user_id = '1' OR '1'='1'`.
  - `--`: SQL comment that ignores any trailing query parts (e.g., `'` closing the string).
- **Resulting Query**:
  ```sql
  SELECT first_name, last_name FROM users WHERE user_id = '1' OR '1'='1' -- '
  ```
  This dumps the entire `users` table, revealing data like:
  - ID: 1, First name: admin, Surname: admin
  - ID: 2, First name: gordonb, Surname: brown

In higher security modes (Medium/High/Impossible), DVWA uses prepared statements or magic quotes, mitigating this.

## Script Breakdown

The `sql_injection.sh` script uses Bash and `curl` to simulate the attack. It handles session persistence via cookies. Here's a step-by-step explanation:

### Script Structure
```bash
#!/bin/bash
# ... (Configuration and cleanup)
```

1. **Configuration**:
   - Sets DVWA URL, login creds, and cookie file for session tracking.
   - Defines cleanup function to remove temp files.

2. **Step 1: Authentication**:
   - POSTs login form data to `/login.php`.
   - Saves PHPSESSID cookie to maintain logged-in state (DVWA requires login for vuln pages).
   - Error check: Exits if curl fails (e.g., server down).

3. **Step 2: Injection Execution**:
   - Constructs URL with payload: `/vulnerabilities/sqli/?id=1'%20OR%20'1'%3D'1'%20--&Submit=Submit` (URL-encoded).
   - GET request with cookie header to fetch the vulnerable page.
   - Captures HTML response.

4. **Step 3: Response Analysis**:
   - Greps for indicators like "First name" or "Surname" to confirm dump.
   - Prints excerpt if successful; otherwise, notes potential issues (e.g., wrong security level).
   - Outputs full response length for debugging.

### Running the Script
- **Make Executable**: `chmod +x sql_injection.sh`
- **Execute**: `./sql_injection.sh`
- **Expected Output**:
  ```
  Starting DVWA SQL Injection Automation...
  Step 1: Logging in to DVWA...
  Login successful. Session cookie saved.
  Step 2: Executing SQL Injection...
  Step 3: SQL Injection Response (excerpt):
  Success: Vulnerability exploited! Response indicates data dump.
  Excerpt:
  <tr class='row_odd'><td>1</td><td>admin</td><td>admin</td></tr>
  <tr class='row_even'><td>2</td><td>gordonb</td><td>brown</td></tr>
  ...
  Script completed.
  ```

## Security Implications

### Risks Demonstrated
- **Data Exposure**: Leaks PII (e.g., names, IDs); in real apps, could include emails, hashes, or CC details.
- **Escalation Potential**: Could chain to UNION-based SQLi for schema dumps (`UNION SELECT table_name FROM information_schema.tables`) or blind SQLi for boolean extraction.
- **Broader Impact**: If DB has elevated privileges, leads to RCE, file reads, or server compromise.

### Mitigation Strategies
1. **Input Sanitization**: Use prepared statements (PDO in PHP) or parameterized queries.
2. **Escape Inputs**: Libraries like `mysqli_real_escape_string()` (but prefer params).
3. **Web Application Firewall (WAF)**: Tools like ModSecurity detect payloads.
4. **Least Privilege**: Run DB user with read-only access to specific tables.
5. **Security Levels in DVWA**: Set to High/Impossible to test defenses; audit code for direct concatenation.
6. **Monitoring**: Log queries; use tools like SQLMap for automated pentesting.

### Testing in DVWA
- **Setup**: Follow DVWA steps (MySQL login, Apache start, access via localhost).
- **Variations**:
  - Error-based: Append `AND 1=CONVERT(int, (SELECT @@version))` for DB info.
  - Blind: Use sleep-based timing (e.g., `AND IF(1=1, SLEEP(5), 0)`).
- **Tools for Advanced Attacks**: sqlmap (`sqlmap -u "http://localhost/DVWA/vulnerabilities/sqli/?id=1&Submit=Submit" --cookie="PHPSESSID=..." --level=5`).


