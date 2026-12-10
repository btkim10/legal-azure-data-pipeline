import re
from pathlib import Path

SCHEMA_PATH = Path("../sql/schema.sql")
OUTPUT_PATH = Path("dummy_database.sql")

# 1. Strip database/user-specific header statements so the DDL is portable & sanitized
raw_sql = SCHEMA_PATH.read_text(encoding="utf-16")

# Keep only CREATE TABLE blocks (strip CREATE DATABASE, CREATE USER, sp_addrolemember)
table_blocks = re.findall(
    r"(CREATE TABLE \[dbo\]\.\[[^\]]+\]\([\s\S]*?\)\s*ON \[PRIMARY\](?:\s*TEXTIMAGE_ON \[PRIMARY\])?\s*GO)",
    raw_sql,
)

# 2. Curated synthetic INSERTs covering edge cases across core tables
synthetic_inserts = """
-- ============================================================================
-- SYNTHETIC SEED DATA (SANITIZED + EDGE CASES FOR BRONZE -> SILVER CLEANING)
-- ============================================================================

INSERT INTO [dbo].[action_types] ([action_type_id], [action_type_name], [description], [disabled], [is_billable]) VALUES
(10, N'Commercial Litigation', N'Dispute resolution matters', 'N', 'Y'),
(20, N'Conveyancing VIC', N'Property settlements', 'N', 'Y'),
(99, N'Internal Admin', N'Non-billable firm overhead', 'Y', 'N');
GO

INSERT INTO [dbo].[actions] (
    [action_id], [division_id], [action_name], [action_type_id], [action_type_name],
    [action_status], [action_closed_timestamp], [file_reference], [date_created],
    [assigned_to_participant_id], [assigned_to_participant_name], [quoted_amount]
) VALUES
(1001, 1, N'Acme Holdings v Northstar', 10, N'Commercial Litigation', N'Active', NULL, N'LIT-2026-001', '2026-01-10', 501, N'A. Lawyer', 15000.00),
(1002, 1, N'Beacon Retail Purchase', 20, N'Conveyancing VIC', N'Closed', N'2026-04-18T14:30:00Z', N'CON-2026-042', '2026-02-01', 502, N'B. Solicitor', 3200.00),
(1003, 2, N'Legacy Matter - Edge Case', 10, N'Commercial Litigation', N'Closed', N'', N'LIT-2025-999', '2025-11-05', 501, N'A. Lawyer', NULL),
(1004, 1, N'Internal Pro Bono', 99, N'Internal Admin', N'Active', NULL, NULL, '2026-03-12', 503, N'C. Counsel', 0.00);
GO

INSERT INTO [dbo].[client_billing_invoices] (
    [sale_purchase_id], [division_id], [our_reference], [sale_purchase_date], [payment_due_date],
    [action_id], [action_name], [invoice_status], [approval_status], [currency_code],
    [total_inclusive], [total_exclusive], [fee_discount_type], [fee_discount_percentage], [fee_discount_amount], [consolidation_id]
) VALUES
(7001, 1, N'INV-10001', '2026-02-15', '2026-03-15', 1001, N'Acme Holdings v Northstar', N'Paid', N'Approved', N'AUD', 5500.00, 5000.00, NULL, NULL, 0.00, NULL),
(7002, 1, N'INV-10002', '2026-03-20', '2026-04-20', 1001, N'Acme Holdings v Northstar', N'PartPaid', N'Approved', N'AUD', 4400.00, 4000.00, N'Percentage', 10.000000, 400.00, NULL),
(7003, 1, N'INV-10003', '2026-04-01', '2026-05-01', 1002, N'Beacon Retail Purchase', N'WrittenOff', N'Approved', N'AUD', 2200.00, 2000.00, NULL, NULL, NULL, NULL),
(7004, 2, N'INV-10004', '2026-04-10', NULL, 1003, N'Legacy Matter - Edge Case', N'Unpaid', N'Approved', N'AUD', 0.00, 0.00, NULL, NULL, NULL, 9001);
GO

INSERT INTO [dbo].[applied_payments] (
    [payment_id], [sale_purchase_id], [amount_applied], [credit_id], [credit_applied_date], [write_off_amount]
) VALUES
(8001, 7001, 5500.00, NULL, '2026-03-10', 0.00),
(8002, 7002, 2000.00, NULL, '2026-04-12', 0.00),
(8003, 7003, 0.00, NULL, '2026-04-25', 2200.00);
GO

INSERT INTO [dbo].[time_entries] (
    [time_entry_id], [timekeeper_participant_id], [timekeeper], [division_id], [timesheet_date],
    [action_id], [action_name], [action_type_id], [action_type_name], [is_billable],
    [actual_hours], [billable_hours], [rate_unit_price], [billable_amount], [sale_purchase_id],
    [description], [is_written_off], [write_off_metadata]
) VALUES
(3001, 501, N'A. Lawyer', 1, '2026-02-10', 1001, N'Acme Holdings v Northstar', 10, N'Commercial Litigation', 'Y', 10.00, 10.00, 500.00, 5000.00, 7001, N'Drafting statement of claim', 'N', NULL),
(3002, 501, N'A. Lawyer', 1, '2026-03-15', 1001, N'Acme Holdings v Northstar', 10, N'Commercial Litigation', 'Y', 9.50, 8.00, 500.00, 4000.00, 7002, N'Discovery review (capped)', 'N', NULL),
(3003, 502, N'B. Solicitor', 1, '2026-03-28', 1002, N'Beacon Retail Purchase', 20, N'Conveyancing VIC', 'Y', 5.00, 5.00, 400.00, 2000.00, 7003, N'Contract review - written off', 'Y', N'{"reason": "client_goodwill"}'),
(3004, 501, N'A. Lawyer', 1, '2026-05-01', 1001, N'Acme Holdings v Northstar', 10, N'Commercial Litigation', 'Y', 2.50, 2.50, 500.00, 1250.00, NULL, N'Unbilled WIP entry', 'N', NULL),
(3005, 503, N'C. Counsel', 1, '2026-05-02', 1004, N'Internal Pro Bono', 99, N'Internal Admin', 'N', 3.00, 0.00, 0.00, 0.00, NULL, N'Non-billable admin time', NULL, NULL);
GO
"""

OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)
OUTPUT_PATH.write_text("\n\n".join(table_blocks) + "\n" + synthetic_inserts, encoding="utf-8")
print(f"Wrote {len(table_blocks)} sanitized tables + synthetic edge-case rows to {OUTPUT_PATH}")