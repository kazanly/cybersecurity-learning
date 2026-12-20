# Incident ticket example

Title: CRM - error 500 when opening the "Deals" section (1 user)
Type: Incident
Priority: P2

Description:
Ivan Petrov (Sales) reports that opening the "Deals" section in the CRM returns
error 500. Other employees can open the section normally. Started today ~18:00.

Steps to reproduce:
1. Log in to the CRM as Petrov
2. Open the "Deals" section
3. Error 500 appears

Expected: the "Deals" section opens with the list of deals
Actual: the page returns error 500

Environment: Windows 11, Chrome, CRM web version
Impact: 1 user (others unaffected)

Next step (L1): check Petrov's account role/permissions; if OK, escalate to L2
(possible server-side error for this specific account).
