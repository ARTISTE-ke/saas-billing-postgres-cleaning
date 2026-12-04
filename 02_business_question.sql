--QUESTION 1--
Master Customer Directory (VP of Operations): Build a clean, deduplicated customer directory with standardized IDs, proper title-cased names, valid lowercase emails, standardized country codes (US, KE, UK), and a true DATE column for signup_date. Exclude any unidentifiable ghost records, and if a customer appears twice, keep the record with the earliest valid signup date.
--QUESTION 2--
True Active Monthly Recurring Revenue (Finance Director): What is our true active MRR broken down by standardized plan_tier (Basic, Pro, Enterprise)? Deduplicate subscriptions, strip currency symbols/text, ignore invalid or negative rates, and exclude orphan subscriptions.
  ;
