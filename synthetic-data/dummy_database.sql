CREATE TABLE [dbo].[action_data_collections_flattened](
	[action_id] [int] NULL,
	[action_type_id] [int] NULL,
	[data_collection_id] [int] NULL,
	[data_collection_name] [nvarchar](max) NULL,
	[data_collection_record_id] [int] NULL,
	[data_field_name] [nvarchar](max) NULL,
	[data_type] [nvarchar](max) NULL,
	[string_value] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_action_data_collections_flattened] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[action_participant_custom_data_values](
	[action_id] [int] NULL,
	[division_id] [int] NULL,
	[action_name] [nvarchar](max) NULL,
	[participant_id] [int] NULL,
	[is_company] [char](1) NULL,
	[display_name] [nvarchar](max) NULL,
	[participant_type_id] [int] NULL,
	[participant_type_name] [nvarchar](max) NULL,
	[field_name] [nvarchar](max) NULL,
	[field_value] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_action_participant_custom_data_values] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[action_participants](
	[action_id] [int] NULL,
	[division_id] [int] NULL,
	[action_name] [nvarchar](max) NULL,
	[participant_type_id] [int] NULL,
	[participant_type_name] [nvarchar](max) NULL,
	[participant_number] [int] NULL,
	[participant_id] [int] NULL,
	[display_name] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_action_participants] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[action_types](
	[action_type_id] [int] NOT NULL,
	[action_type_name] [nvarchar](max) NULL,
	[description] [nvarchar](max) NULL,
	[disabled] [char](1) NULL,
	[is_billable] [char](1) NULL,
 CONSTRAINT [PK_action_types] PRIMARY KEY CLUSTERED 
(
	[action_type_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[actions](
	[action_id] [int] NOT NULL,
	[division_id] [int] NULL,
	[action_name] [nvarchar](max) NULL,
	[action_type_id] [int] NULL,
	[action_type_name] [nvarchar](max) NULL,
	[action_status] [nvarchar](max) NULL,
	[action_closed_timestamp] [nvarchar](max) NULL,
	[file_reference] [nvarchar](max) NULL,
	[date_created] [date] NULL,
	[current_step] [nvarchar](max) NULL,
	[current_step_duration] [nvarchar](max) NULL,
	[last_activity] [datetime] NULL,
	[assigned_to_participant_id] [int] NULL,
	[assigned_to_participant_name] [nvarchar](max) NULL,
	[probability] [int] NULL,
	[expected_sale_date] [date] NULL,
	[expected_sale_amount] [numeric](18, 2) NULL,
	[currency_code] [nvarchar](max) NULL,
	[sale_status] [nvarchar](max) NULL,
	[actual_sale_date] [date] NULL,
	[actual_sale_amount] [numeric](18, 2) NULL,
	[marketing_medium_id] [int] NULL,
	[marketing_event_id] [int] NULL,
	[quoted_amount] [numeric](18, 2) NULL,
	[quote_is_for] [nvarchar](max) NULL,
 CONSTRAINT [PK_actions] PRIMARY KEY CLUSTERED 
(
	[action_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[applied_payments](
	[payment_id] [int] NOT NULL,
	[sale_purchase_id] [int] NULL,
	[amount_applied] [numeric](18, 2) NULL,
	[credit_id] [int] NULL,
	[credit_applied_date] [date] NULL,
	[write_off_amount] [numeric](18, 2) NULL,
 CONSTRAINT [PK_applied_payments] PRIMARY KEY CLUSTERED 
(
	[payment_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[client_billing_invoice_allocations](
	[gl_allocation_id] [int] NOT NULL,
	[ac_account_id] [int] NULL,
	[sale_purchase_id] [int] NULL,
	[division_id] [int] NULL,
	[entry_type] [nvarchar](max) NULL,
	[participant_id] [int] NULL,
	[display_name] [nvarchar](max) NULL,
	[action_id] [int] NULL,
	[action_name] [nvarchar](max) NULL,
	[amount] [numeric](18, 2) NULL,
	[source] [nvarchar](max) NULL,
	[payment_id] [int] NULL,
	[payment_date] [date] NULL,
	[payment_type] [nvarchar](max) NULL,
	[notes] [nvarchar](max) NULL,
 CONSTRAINT [PK_client_billing_invoice_allocations] PRIMARY KEY CLUSTERED 
(
	[gl_allocation_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[client_billing_invoices](
	[sale_purchase_id] [int] NOT NULL,
	[division_id] [int] NULL,
	[our_reference] [nvarchar](max) NULL,
	[sale_purchase_date] [date] NULL,
	[payment_due_date] [date] NULL,
	[action_id] [int] NULL,
	[action_name] [nvarchar](max) NULL,
	[invoice_status] [nvarchar](max) NULL,
	[approval_status] [nvarchar](max) NULL,
	[currency_code] [nvarchar](max) NULL,
	[total_inclusive] [numeric](18, 2) NULL,
	[total_exclusive] [numeric](18, 2) NULL,
	[fee_discount_type] [nvarchar](max) NULL,
	[fee_discount_percentage] [numeric](18, 6) NULL,
	[fee_discount_amount] [numeric](18, 2) NULL,
	[consolidation_id] [int] NULL,
 CONSTRAINT [PK_client_billing_invoices] PRIMARY KEY CLUSTERED 
(
	[sale_purchase_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[client_draft_invoices](
	[sale_purchase_id] [int] NOT NULL,
	[division_id] [int] NULL,
	[our_reference] [nvarchar](max) NULL,
	[sale_purchase_date] [date] NULL,
	[payment_due_date] [date] NULL,
	[action_id] [int] NULL,
	[action_name] [nvarchar](max) NULL,
	[invoice_status] [nvarchar](max) NULL,
	[approval_status] [nvarchar](max) NULL,
	[currency_code] [nvarchar](max) NULL,
	[total_inclusive] [numeric](18, 2) NULL,
	[total_exclusive] [numeric](18, 2) NULL,
	[fee_discount_type] [nvarchar](max) NULL,
	[fee_discount_percentage] [numeric](18, 6) NULL,
	[fee_discount_amount] [numeric](18, 2) NULL,
 CONSTRAINT [PK_client_draft_invoices] PRIMARY KEY CLUSTERED 
(
	[sale_purchase_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[contacts](
	[participant_id] [int] NULL,
	[is_company] [char](1) NULL,
	[division_id] [int] NULL,
	[salutation] [nvarchar](max) NULL,
	[first_name] [nvarchar](max) NULL,
	[last_name] [nvarchar](max) NULL,
	[company_name] [nvarchar](max) NULL,
	[display_name] [nvarchar](max) NULL,
	[occupation] [nvarchar](max) NULL,
	[address_line_1] [nvarchar](max) NULL,
	[address_line_2] [nvarchar](max) NULL,
	[county] [nvarchar](max) NULL,
	[city] [nvarchar](max) NULL,
	[state_province] [nvarchar](max) NULL,
	[post_code] [nvarchar](max) NULL,
	[country_id] [nvarchar](max) NULL,
	[e_mail] [nvarchar](max) NULL,
	[tax_number] [nvarchar](max) NULL,
	[mailing_address_line_1] [nvarchar](max) NULL,
	[mailing_address_line_2] [nvarchar](max) NULL,
	[mailing_county] [nvarchar](max) NULL,
	[mailing_city] [nvarchar](max) NULL,
	[mailing_state_province] [nvarchar](max) NULL,
	[mailing_post_code] [nvarchar](max) NULL,
	[mailing_country_id] [nvarchar](max) NULL,
	[phone_1] [nvarchar](max) NULL,
	[phone_2] [nvarchar](max) NULL,
	[phone_3] [nvarchar](max) NULL,
	[phone_4] [nvarchar](max) NULL,
	[country_subdivision_id] [nvarchar](max) NULL,
	[date_of_birth] [nvarchar](max) NULL,
	[country_id_of_birth] [nvarchar](max) NULL,
	[gender] [char](1) NULL,
	[gender_type_name] [nvarchar](max) NULL,
	[is_deceased] [char](1) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_contacts] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_11_adjustments](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[ItemAmount] [numeric](18, 2) NULL,
	[ItemDesc] [nvarchar](max) NULL,
	[ItemFavour] [nvarchar](max) NULL,
	[ItemGST] [nvarchar](max) NULL,
	[ItemInclude] [nvarchar](max) NULL,
	[ItemPaidFrom] [date] NULL,
	[ItemPaidTo] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_11_adjustments] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_11_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_11_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_11_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_11_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_11_settlement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[BusinessName] [nvarchar](max) NULL,
	[DepositPaid] [numeric](18, 2) NULL,
	[PurchasePrice] [numeric](18, 2) NULL,
	[PurchasePriceLessDeposit] [nvarchar](max) NULL,
	[SettlementAmount] [nvarchar](max) NULL,
	[SettlementDate] [datetime] NULL,
	[SettlementPlace] [nvarchar](max) NULL,
	[TotalAdjustments] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_11_settlement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_13_resource_info](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[account_id] [nvarchar](max) NULL,
	[location] [nvarchar](max) NULL,
	[notes] [nvarchar](max) NULL,
	[password] [nvarchar](max) NULL,
	[user_name] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_13_resource_info] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_132_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_132_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_132_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_132_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_132_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_132_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_14_adjustments](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[ItemAmount] [numeric](18, 2) NULL,
	[ItemDesc] [nvarchar](max) NULL,
	[ItemFavour] [nvarchar](max) NULL,
	[ItemGST] [nvarchar](max) NULL,
	[ItemInclude] [nvarchar](max) NULL,
	[ItemPaidFrom] [date] NULL,
	[ItemPaidTo] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_14_adjustments] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_14_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_14_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_14_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_14_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_14_settlement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[BusinessName] [nvarchar](max) NULL,
	[DepositPaid] [numeric](18, 2) NULL,
	[PurchasePrice] [numeric](18, 2) NULL,
	[PurchasePriceLessDeposit] [nvarchar](max) NULL,
	[SettlementAmount] [nvarchar](max) NULL,
	[SettlementDate] [datetime] NULL,
	[SettlementPlace] [nvarchar](max) NULL,
	[TotalAdjustments] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_14_settlement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_16_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_16_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_16_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_16_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_165_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_165_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_165_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_165_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_165_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_165_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_assets](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Asset_Name] [nvarchar](max) NULL,
	[from_date] [date] NULL,
	[to_date] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_assets] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_employee](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[benefits] [nvarchar](max) NULL,
	[end_date] [date] NULL,
	[gross_bonus_amount] [numeric](18, 2) NULL,
	[gross_bonus_units] [nvarchar](max) NULL,
	[gross_pay_amount] [numeric](18, 2) NULL,
	[gross_pay_units] [nvarchar](max) NULL,
	[income_tax_code] [nvarchar](max) NULL,
	[income_tax_no] [nvarchar](max) NULL,
	[job_desc] [nvarchar](max) NULL,
	[leave_allowance] [nvarchar](max) NULL,
	[nature] [nvarchar](max) NULL,
	[OperationsRole] [nvarchar](max) NULL,
	[payroll_frequency] [nvarchar](max) NULL,
	[position] [nvarchar](max) NULL,
	[start_date] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_employee] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_leave](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[approved] [nvarchar](max) NULL,
	[approved_by] [nvarchar](max) NULL,
	[end_date] [date] NULL,
	[hours] [numeric](18, 2) NULL,
	[notes] [nvarchar](max) NULL,
	[start_date] [date] NULL,
	[type] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_leave] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_other_documents](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Document_Name] [nvarchar](max) NULL,
	[from_date] [date] NULL,
	[nd_link] [nvarchar](max) NULL,
	[to_date] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_other_documents] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_practicing_certificates](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Document_Name] [nvarchar](max) NULL,
	[nd_link] [nvarchar](max) NULL,
	[valid_from] [date] NULL,
	[valid_to] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_practicing_certificates] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_review](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[employee_notes] [nvarchar](max) NULL,
	[next_period_goals] [nvarchar](max) NULL,
	[next_review_date] [date] NULL,
	[review_date] [date] NULL,
	[reviewer] [nvarchar](max) NULL,
	[reviewer_notes] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_review] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_17_salaryhistory](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[EndDate] [date] NULL,
	[NotionalSalary] [nvarchar](max) NULL,
	[OperationsRole] [nvarchar](max) NULL,
	[PercentageApplied] [numeric](18, 2) NULL,
	[Position] [nvarchar](max) NULL,
	[SalaryAmount] [numeric](18, 2) NULL,
	[StartDate] [date] NULL,
	[Team] [nvarchar](max) NULL,
	[Type] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_17_salaryhistory] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_18_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_18_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_18_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_18_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_19_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_19_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_19_gl_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[engagement_type] [nvarchar](max) NULL,
	[fee_est] [numeric](18, 2) NULL,
	[initial_appointment] [nvarchar](max) NULL,
	[problem_desc] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_19_gl_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_198_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_198_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_198_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_198_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_198_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_198_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_198_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_198_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_20_resource_info](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[account_id] [nvarchar](max) NULL,
	[location] [nvarchar](max) NULL,
	[notes] [nvarchar](max) NULL,
	[password] [nvarchar](max) NULL,
	[user_name] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_20_resource_info] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_21_asset_info](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[category] [nvarchar](max) NULL,
	[internal_no] [nvarchar](max) NULL,
	[location] [nvarchar](max) NULL,
	[manufacturer] [nvarchar](max) NULL,
	[model] [nvarchar](max) NULL,
	[notes] [nvarchar](max) NULL,
	[serial_no] [nvarchar](max) NULL,
	[specifications] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_21_asset_info] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_21_depreciation](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[depreciation_date] [date] NULL,
	[depreciation_notes] [nvarchar](max) NULL,
	[new_book_value] [numeric](18, 2) NULL,
	[tax_value] [numeric](18, 2) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_21_depreciation] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_21_insurance](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[expiry_date] [date] NULL,
	[insured_amount] [numeric](18, 2) NULL,
	[notes] [nvarchar](max) NULL,
	[policy_number] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_21_insurance] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_21_maintenance](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[cost_labor] [numeric](18, 2) NULL,
	[cost_parts] [numeric](18, 2) NULL,
	[maintenance_date] [date] NULL,
	[maintenance_performed] [nvarchar](max) NULL,
	[next_maintenance_notes] [nvarchar](max) NULL,
	[next_maintenenace_date] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_21_maintenance] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_21_ownership](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[date_acquired] [date] NULL,
	[initial_value] [numeric](18, 2) NULL,
	[ownership_notes] [nvarchar](max) NULL,
	[type] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_21_ownership] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_22_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_22_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_22_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_22_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_22_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_22_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_22_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_22_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_22_trustdetails](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Appointor1] [nvarchar](max) NULL,
	[Appointor1address] [nvarchar](max) NULL,
	[Appointor2] [nvarchar](max) NULL,
	[Appointor2address] [nvarchar](max) NULL,
	[Beneficiary1] [nvarchar](max) NULL,
	[Beneficiary1address] [nvarchar](max) NULL,
	[Beneficiary2] [nvarchar](max) NULL,
	[Beneficiary2address] [nvarchar](max) NULL,
	[Director1ofTrusteeCompany] [nvarchar](max) NULL,
	[Director2ofTrusteeCompany] [nvarchar](max) NULL,
	[Guardian1] [nvarchar](max) NULL,
	[Guardian1address] [nvarchar](max) NULL,
	[Guardian2] [nvarchar](max) NULL,
	[Guardian2address] [nvarchar](max) NULL,
	[SettlorAddress] [nvarchar](max) NULL,
	[SettlorName] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Trustee] [nvarchar](max) NULL,
	[TrusteeAddress] [nvarchar](max) NULL,
	[TrustName] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_22_trustdetails] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_23_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_23_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_23_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_23_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_23_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_23_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_23_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_23_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_23_trustdetails](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Appointor1] [nvarchar](max) NULL,
	[Appointor1address] [nvarchar](max) NULL,
	[Appointor2] [nvarchar](max) NULL,
	[Appointor2address] [nvarchar](max) NULL,
	[Beneficiary1] [nvarchar](max) NULL,
	[Beneficiary1address] [nvarchar](max) NULL,
	[Beneficiary2] [nvarchar](max) NULL,
	[Beneficiary2address] [nvarchar](max) NULL,
	[Director1ofTrusteeCompany] [nvarchar](max) NULL,
	[Director2ofTrusteeCompany] [nvarchar](max) NULL,
	[Guardian1] [nvarchar](max) NULL,
	[Guardian1address] [nvarchar](max) NULL,
	[Guardian2] [nvarchar](max) NULL,
	[Guardian2address] [nvarchar](max) NULL,
	[SettlorAddress] [nvarchar](max) NULL,
	[SettlorName] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Trustee] [nvarchar](max) NULL,
	[TrusteeAddress] [nvarchar](max) NULL,
	[TrustName] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_23_trustdetails] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_231_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_231_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_231_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_231_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_231_rl](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[bg] [nvarchar](max) NULL,
	[centre] [nvarchar](max) NULL,
	[CentreAddress] [nvarchar](max) NULL,
	[commencement] [date] NULL,
	[gross] [nvarchar](max) NULL,
	[hodate] [date] NULL,
	[Incentive] [nvarchar](max) NULL,
	[option] [nvarchar](max) NULL,
	[permitteduse] [nvarchar](max) NULL,
	[PG] [nvarchar](max) NULL,
	[premise] [nvarchar](max) NULL,
	[Rent] [nvarchar](max) NULL,
	[review] [nvarchar](max) NULL,
	[review_rate] [nvarchar](max) NULL,
	[RF_period] [numeric](18, 2) NULL,
	[Term] [nvarchar](max) NULL,
	[tradingname] [nvarchar](max) NULL,
	[Type] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_231_rl] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_231_testingdc](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_231_testingdc] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_231_trustdetails](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Appointor1] [nvarchar](max) NULL,
	[Appointor1address] [nvarchar](max) NULL,
	[Appointor2] [nvarchar](max) NULL,
	[Appointor2address] [nvarchar](max) NULL,
	[Beneficiary1] [nvarchar](max) NULL,
	[Beneficiary1address] [nvarchar](max) NULL,
	[Beneficiary2] [nvarchar](max) NULL,
	[Beneficiary2address] [nvarchar](max) NULL,
	[Director1ofTrusteeCompany] [nvarchar](max) NULL,
	[Director2ofTrusteeCompany] [nvarchar](max) NULL,
	[Guardian1] [nvarchar](max) NULL,
	[Guardian1address] [nvarchar](max) NULL,
	[Guardian2] [nvarchar](max) NULL,
	[Guardian2address] [nvarchar](max) NULL,
	[numberof_appointors] [nvarchar](max) NULL,
	[NumberofAppointors] [numeric](18, 2) NULL,
	[NumberofBeneficiaries] [numeric](18, 2) NULL,
	[numberOf_guardians] [nvarchar](max) NULL,
	[NumberOfGuardians] [numeric](18, 2) NULL,
	[SettlementDate] [date] NULL,
	[SettlorAddress] [nvarchar](max) NULL,
	[SettlorName] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Trustee] [nvarchar](max) NULL,
	[TrusteeAddress] [nvarchar](max) NULL,
	[TrustName] [nvarchar](max) NULL,
	[Vestingdate] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_231_trustdetails] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_24_dates](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Auction_Date] [date] NULL,
	[Bal_Dep_Due] [date] NULL,
	[Build_Pest_Due] [date] NULL,
	[Contract_Date] [date] NULL,
	[Cooling_Off] [date] NULL,
	[Due_Diligence_Due] [date] NULL,
	[Finance_Due] [date] NULL,
	[Init_Deposit_Due] [date] NULL,
	[Instruction_Date] [date] NULL,
	[Mortgage] [nvarchar](max) NULL,
	[Mortgage_Dis_Date] [date] NULL,
	[Not_Proceeding_Date] [date] NULL,
	[Settlement_Date] [date] NULL,
	[special1_date] [date] NULL,
	[special2_date] [date] NULL,
	[special3_date] [date] NULL,
	[special4_date] [date] NULL,
	[special5_date] [date] NULL,
	[Unconditional_Date] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_24_dates] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_24_deed](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[deedagreement] [nvarchar](max) NULL,
	[deed_title] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_24_deed] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_24_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_24_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_24_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[acting_for] [nvarchar](max) NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[voi_comp] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_24_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_24_financial_info](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Bal_Deposit_Amount] [numeric](18, 2) NULL,
	[Contact_Price] [numeric](18, 2) NULL,
	[Financial_Notes] [nvarchar](max) NULL,
	[For_PurCGT_Amount] [numeric](18, 2) NULL,
	[For_PurCGT_Applies] [nvarchar](max) NULL,
	[GST_Included] [nvarchar](max) NULL,
	[GST_With_Amount] [numeric](18, 2) NULL,
	[GST_With_Applies] [nvarchar](max) NULL,
	[Int_Dep_Amount] [numeric](18, 2) NULL,
	[Lenders_Funds_Available] [numeric](18, 2) NULL,
	[Settlement_Adj_Amount] [numeric](18, 2) NULL,
	[Stamp_Deposit_Amount] [numeric](18, 2) NULL,
	[Tot_Dep_Amount] [numeric](18, 2) NULL,
	[Trans_Duty_Status] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_24_financial_info] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_24_property_info](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Address] [nvarchar](max) NULL,
	[Local_Auth] [nvarchar](max) NULL,
	[Lot_Number] [nvarchar](max) NULL,
	[Mortgages_Title] [nvarchar](max) NULL,
	[Other] [nvarchar](max) NULL,
	[Planning_Info] [nvarchar](max) NULL,
	[Plan_Number] [nvarchar](max) NULL,
	[Plan_Type] [nvarchar](max) NULL,
	[Postcode] [nvarchar](max) NULL,
	[Proprietor_Title] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Suburb] [nvarchar](max) NULL,
	[Tenancy] [nvarchar](max) NULL,
	[Title_Ref] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_24_property_info] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_24_settlementvic](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[SetCalc_AdjustmentDate_X] [date] NULL,
	[SetCalc_BalanceAfterSettlement_X] [numeric](18, 2) NULL,
	[SetCalc_CaaAmount_X] [numeric](18, 2) NULL,
	[SetCalc_CaaCsCCa_X] [numeric](18, 2) NULL,
	[SetCalc_CaaCsCL_X] [nvarchar](max) NULL,
	[SetCalc_CaaFromDate_X] [date] NULL,
	[SetCalc_CaaGSTapp_X] [nvarchar](max) NULL,
	[SetCalc_CaaIaoA_X] [numeric](18, 2) NULL,
	[SetCalc_CaaInstPaid_X] [numeric](18, 2) NULL,
	[SetCalc_CaaOwingOrPaid_X] [nvarchar](max) NULL,
	[SetCalc_CaaPayee_X] [nvarchar](max) NULL,
	[SetCalc_CaaSelect_X] [nvarchar](max) NULL,
	[SetCalc_CaaToDate_X] [date] NULL,
	[SetCalc_CaaType_X] [nvarchar](max) NULL,
	[SetCalc_ChequesDetailsBox_X] [nvarchar](max) NULL,
	[SetCalc_ChequesTotal_X] [numeric](18, 2) NULL,
	[SetCalc_CoRatesAmount_X] [numeric](18, 2) NULL,
	[SetCalc_CoRatesCsCCa_X] [numeric](18, 2) NULL,
	[SetCalc_CoRatesCsCL_X] [nvarchar](max) NULL,
	[SetCalc_CoRatesFromDate_X] [date] NULL,
	[SetCalc_CoRatesGSTapp_X] [nvarchar](max) NULL,
	[SetCalc_CoRatesIaoA_X] [numeric](18, 2) NULL,
	[SetCalc_CoRatesInstPaid_X] [numeric](18, 2) NULL,
	[SetCalc_CoRatesOwingOrPaid_X] [nvarchar](max) NULL,
	[SetCalc_CoRatesPayee_X] [nvarchar](max) NULL,
	[SetCalc_CoRatesSelect_X] [nvarchar](max) NULL,
	[SetCalc_CoRatesToDate_X] [date] NULL,
	[SetCalc_InitialDeposit_X] [numeric](18, 2) NULL,
	[SetCalc_LfaAmount_X] [numeric](18, 2) NULL,
	[SetCalc_LfaFromDate_X] [date] NULL,
	[SetCalc_LfaPeriod_X] [nvarchar](max) NULL,
	[SetCalc_LfaSelect_X] [nvarchar](max) NULL,
	[SetCalc_LfaToDate_X] [date] NULL,
	[SetCalc_LtaxAmount_X] [numeric](18, 2) NULL,
	[SetCalc_LtaxCsCCa_X] [numeric](18, 2) NULL,
	[SetCalc_LtaxCsCL_X] [nvarchar](max) NULL,
	[SetCalc_LtaxFromDate_X] [date] NULL,
	[SetCalc_LtaxGSTapp_X] [nvarchar](max) NULL,
	[SetCalc_LtaxIaoA_X] [numeric](18, 2) NULL,
	[SetCalc_LtaxInstPaid_X] [numeric](18, 2) NULL,
	[SetCalc_LtaxOwingOrPaid_X] [nvarchar](max) NULL,
	[SetCalc_LtaxPayee_X] [nvarchar](max) NULL,
	[SetCalc_LtaxSelect_X] [nvarchar](max) NULL,
	[SetCalc_LtaxToDate_X] [date] NULL,
	[SetCalc_Naa2Amount_X] [numeric](18, 2) NULL,
	[SetCalc_Naa2Description_X] [nvarchar](max) NULL,
	[SetCalc_Naa2PayableBy_X] [nvarchar](max) NULL,
	[SetCalc_Naa2Select_X] [nvarchar](max) NULL,
	[SetCalc_Naa3Amount_X] [numeric](18, 2) NULL,
	[SetCalc_Naa3Description_X] [nvarchar](max) NULL,
	[SetCalc_Naa3PayableBy_X] [nvarchar](max) NULL,
	[SetCalc_Naa3Select_X] [nvarchar](max) NULL,
	[SetCalc_NaaAmount_X] [numeric](18, 2) NULL,
	[SetCalc_NaaDescription_X] [nvarchar](max) NULL,
	[SetCalc_NaaPayableBy_X] [nvarchar](max) NULL,
	[SetCalc_NaaSelect_X] [nvarchar](max) NULL,
	[SetCalc_oCorpAmount_X] [numeric](18, 2) NULL,
	[SetCalc_oCorpCsCCa_X] [numeric](18, 2) NULL,
	[SetCalc_oCorpCsCL_X] [nvarchar](max) NULL,
	[SetCalc_oCorpFromDate_X] [date] NULL,
	[SetCalc_oCorpGSTapp_X] [nvarchar](max) NULL,
	[SetCalc_oCorpIaoA_X] [numeric](18, 2) NULL,
	[SetCalc_oCorpInstPaid_X] [numeric](18, 2) NULL,
	[SetCalc_oCorpOwingOrPaid_X] [nvarchar](max) NULL,
	[SetCalc_oCorpPayee_X] [nvarchar](max) NULL,
	[SetCalc_oCorpSelect_X] [nvarchar](max) NULL,
	[SetCalc_oCorpToDate_X] [date] NULL,
	[SetCalc_Parties_X] [nvarchar](max) NULL,
	[SetCalc_PenIntAmountOut_X] [numeric](18, 2) NULL,
	[SetCalc_PenIntFromDate_X] [date] NULL,
	[SetCalc_PenIntInterestRate_X] [numeric](18, 2) NULL,
	[SetCalc_PenIntPayableBy_X] [nvarchar](max) NULL,
	[SetCalc_PenIntSelect_X] [nvarchar](max) NULL,
	[SetCalc_PenIntToDate_X] [date] NULL,
	[SetCalc_PropertyAddress_X] [nvarchar](max) NULL,
	[SetCalc_PurchasePrice_X] [numeric](18, 2) NULL,
	[SetCalc_RentAmount_X] [numeric](18, 2) NULL,
	[SetCalc_RentEndoRp_X] [date] NULL,
	[SetCalc_RentGST_X] [nvarchar](max) NULL,
	[SetCalc_RentOwingOrPaid_X] [nvarchar](max) NULL,
	[SetCalc_RentRentalPeriod_X] [nvarchar](max) NULL,
	[SetCalc_RentSelect_X] [nvarchar](max) NULL,
	[SetCalc_RentStartoRp_X] [date] NULL,
	[SetCalc_SdcLsAAmount_X] [numeric](18, 2) NULL,
	[SetCalc_SdcLsACsCa_X] [numeric](18, 2) NULL,
	[SetCalc_SdcLsACsCsel_X] [nvarchar](max) NULL,
	[SetCalc_SdcLsADateLastRead_X] [date] NULL,
	[SetCalc_SdcLsAPayableFor_X] [nvarchar](max) NULL,
	[SetCalc_SdcLsAPayee_X] [nvarchar](max) NULL,
	[SetCalc_SdcLsASelect_X] [nvarchar](max) NULL,
	[SetCalc_SdcPdCCsCa_X] [numeric](18, 2) NULL,
	[SetCalc_SdcPdCCsCsel_X] [nvarchar](max) NULL,
	[SetCalc_SdcPdCDateLastRead_X] [date] NULL,
	[SetCalc_SdcPdCPayableFor_X] [nvarchar](max) NULL,
	[SetCalc_SdcPdCPayee_X] [nvarchar](max) NULL,
	[SetCalc_SdcPdCPerDayCharge_X] [numeric](18, 2) NULL,
	[SetCalc_SdcPdCSelect_X] [nvarchar](max) NULL,
	[SetCalc_SettlementDate_X] [date] NULL,
	[SetCalc_WaRatesAmount_X] [numeric](18, 2) NULL,
	[SetCalc_WaRatesCsCCa_X] [numeric](18, 2) NULL,
	[SetCalc_WaRatesCsCL_X] [nvarchar](max) NULL,
	[SetCalc_WaRatesFromDate_X] [date] NULL,
	[SetCalc_WaRatesGSTapp_X] [nvarchar](max) NULL,
	[SetCalc_WaRatesIaoA_X] [numeric](18, 2) NULL,
	[SetCalc_WaRatesInstPaid_X] [numeric](18, 2) NULL,
	[SetCalc_WaRatesOwingOrPaid_X] [nvarchar](max) NULL,
	[SetCalc_WaRatesPayee_X] [nvarchar](max) NULL,
	[SetCalc_WaRatesSelect_X] [nvarchar](max) NULL,
	[SetCalc_WaRatesToDate_X] [date] NULL,
	[SetCalc_WuO1LsAAmount_X] [numeric](18, 2) NULL,
	[SetCalc_WuO1LsACsCa_X] [numeric](18, 2) NULL,
	[SetCalc_WuO1LsACsCsel_X] [nvarchar](max) NULL,
	[SetCalc_WuO1LsADateLastRead_X] [date] NULL,
	[SetCalc_WuO1LsAPayableFor_X] [nvarchar](max) NULL,
	[SetCalc_WuO1LsAPayee_X] [nvarchar](max) NULL,
	[SetCalc_WuO1LsASelect_X] [nvarchar](max) NULL,
	[SetCalc_WuO1PdCCsCa_X] [numeric](18, 2) NULL,
	[SetCalc_WuO1PdCCsCsel_X] [nvarchar](max) NULL,
	[SetCalc_WuO1PdCDateLastRead_X] [date] NULL,
	[SetCalc_WuO1PdCPayableFor_X] [nvarchar](max) NULL,
	[SetCalc_WuO1PdCPayee_X] [nvarchar](max) NULL,
	[SetCalc_WuO1PdCPerDayCharge_X] [numeric](18, 2) NULL,
	[SetCalc_WuO1PdCSelect_X] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_24_settlementvic] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_26_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_26_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_26_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_26_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_26_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_26_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_264_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_264_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_264_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_264_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_27_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_27_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_27_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_27_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_27_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_27_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_28_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateRemoved] [date] NULL,
	[DocDate] [date] NULL,
	[DocDescription] [nvarchar](max) NULL,
	[DocNo] [nvarchar](max) NULL,
	[DocType] [nvarchar](max) NULL,
	[Location] [nvarchar](max) NULL,
	[RemovedBy] [nvarchar](max) NULL,
	[RemovedReason] [nvarchar](max) NULL,
	[ReturnMethod] [nvarchar](max) NULL,
	[StoredBy] [nvarchar](max) NULL,
	[StoredDate] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_28_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_28_docsheld](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[DocsHeldSC] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_28_docsheld] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_28_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_28_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_28_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_28_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_29_accounts](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[BPAY] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_29_accounts] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_29_fam](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[COHAB_APPROX] [nvarchar](max) NULL,
	[COHAB_DATE] [date] NULL,
	[COURT_FILE_NO] [nvarchar](max) NULL,
	[DIV_COUNTRY] [nvarchar](max) NULL,
	[DIV_DATE] [date] NULL,
	[DIV_PLACE] [nvarchar](max) NULL,
	[MARRIAGE_COUNTRY] [nvarchar](max) NULL,
	[MARRIAGE_DATE] [date] NULL,
	[MARRIAGE_PLACE] [nvarchar](max) NULL,
	[NEXT_COURT_DATE] [date] NULL,
	[NEXT_COURT_TIME] [nvarchar](max) NULL,
	[SEPARATION_APPROX] [nvarchar](max) NULL,
	[SEPARATION_DATE] [date] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_29_fam] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_29_feeestimate](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[_90ofCost] [nvarchar](max) NULL,
	[Cost] [numeric](18, 2) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_29_feeestimate] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_29_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_29_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_29_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_29_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_297_document_register](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_297_document_register] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_297_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_297_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_297_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_297_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_297_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_297_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_30_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_30_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_30_feeestimate](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[_90ofCost] [nvarchar](max) NULL,
	[Cost] [numeric](18, 2) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_30_feeestimate] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_30_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_30_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_30_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_30_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_31_docregprobate](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_31_docregprobate] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_31_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_31_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_31_trustdetailsprobate](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Appointor1] [nvarchar](max) NULL,
	[Appointor1address] [nvarchar](max) NULL,
	[Appointor2] [nvarchar](max) NULL,
	[Appointor2address] [nvarchar](max) NULL,
	[Beneficiary1] [nvarchar](max) NULL,
	[Beneficiary1address] [nvarchar](max) NULL,
	[Beneficiary2] [nvarchar](max) NULL,
	[Beneficiary2address] [nvarchar](max) NULL,
	[Director1ofTrusteeCompany] [nvarchar](max) NULL,
	[Director2ofTrusteeCompany] [nvarchar](max) NULL,
	[Guardian1] [nvarchar](max) NULL,
	[Guardian1address] [nvarchar](max) NULL,
	[Guardian2] [nvarchar](max) NULL,
	[Guardian2address] [nvarchar](max) NULL,
	[SettlorAddress] [nvarchar](max) NULL,
	[SettlorName] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Trustee] [nvarchar](max) NULL,
	[TrusteeAddress] [nvarchar](max) NULL,
	[TrustName] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_31_trustdetailsprobate] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_32_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_32_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_32_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_32_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_32_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_32_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_32_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_32_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_32_trustdetails](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Appointor1] [nvarchar](max) NULL,
	[Appointor1address] [nvarchar](max) NULL,
	[Appointor2] [nvarchar](max) NULL,
	[Appointor2address] [nvarchar](max) NULL,
	[Beneficiary1] [nvarchar](max) NULL,
	[Beneficiary1address] [nvarchar](max) NULL,
	[Beneficiary2] [nvarchar](max) NULL,
	[Beneficiary2address] [nvarchar](max) NULL,
	[Director1ofTrusteeCompany] [nvarchar](max) NULL,
	[Director2ofTrusteeCompany] [nvarchar](max) NULL,
	[Guardian1] [nvarchar](max) NULL,
	[Guardian1address] [nvarchar](max) NULL,
	[Guardian2] [nvarchar](max) NULL,
	[Guardian2address] [nvarchar](max) NULL,
	[SettlorAddress] [nvarchar](max) NULL,
	[SettlorName] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Trustee] [nvarchar](max) NULL,
	[TrusteeAddress] [nvarchar](max) NULL,
	[TrustName] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_32_trustdetails] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_33_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_33_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_33_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_33_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_33_introducerfeetargets](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[FeeEarner] [nvarchar](max) NULL,
	[Month] [nvarchar](max) NULL,
	[Target] [numeric](18, 2) NULL,
	[Team] [nvarchar](max) NULL,
	[Year] [numeric](18, 2) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_33_introducerfeetargets] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_33_teamallocation](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[MatterType] [nvarchar](max) NULL,
	[Team] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_33_teamallocation] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_330_document_register](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_330_document_register] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_330_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_330_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_330_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_330_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_330_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_330_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_331_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_331_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_331_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_331_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_331_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_331_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_332_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_332_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_332_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_332_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_332_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_332_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_333_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_333_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_333_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_333_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_333_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_333_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_334_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_334_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_334_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_334_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_334_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_334_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_66_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_66_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_66_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_66_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_66_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_66_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_66_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_66_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_66_trustdetails](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Appointor1] [nvarchar](max) NULL,
	[Appointor1address] [nvarchar](max) NULL,
	[Appointor2] [nvarchar](max) NULL,
	[Appointor2address] [nvarchar](max) NULL,
	[Beneficiary1] [nvarchar](max) NULL,
	[Beneficiary1address] [nvarchar](max) NULL,
	[Beneficiary2] [nvarchar](max) NULL,
	[Beneficiary2address] [nvarchar](max) NULL,
	[Director1ofTrusteeCompany] [nvarchar](max) NULL,
	[Director2ofTrusteeCompany] [nvarchar](max) NULL,
	[Guardian1] [nvarchar](max) NULL,
	[Guardian1address] [nvarchar](max) NULL,
	[Guardian2] [nvarchar](max) NULL,
	[Guardian2address] [nvarchar](max) NULL,
	[SettlorAddress] [nvarchar](max) NULL,
	[SettlorName] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Trustee] [nvarchar](max) NULL,
	[TrusteeAddress] [nvarchar](max) NULL,
	[TrustName] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_66_trustdetails] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_8_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_8_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_8_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[CreateVault] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_8_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_8_feeestimate](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[_90ofCost] [nvarchar](max) NULL,
	[Cost] [numeric](18, 2) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_8_feeestimate] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_8_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_8_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_8_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_8_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_99_documentreg](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Comments] [nvarchar](max) NULL,
	[DateReceived] [date] NULL,
	[DateReturned] [date] NULL,
	[Document] [nvarchar](max) NULL,
	[DocumentType] [nvarchar](max) NULL,
	[PersonResponsible] [nvarchar](max) NULL,
	[ReturnedMethod] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_99_documentreg] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_99_engagement](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[anti_dis] [numeric](18, 2) NULL,
	[client_instruc] [nvarchar](max) NULL,
	[conflict_notes] [nvarchar](max) NULL,
	[fee_estimate] [numeric](18, 2) NULL,
	[fee_estimate_gst_dis] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_99_engagement] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_99_firstaml_case_details](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_case_id] [nvarchar](max) NULL,
	[firstaml_case_link] [nvarchar](max) NULL,
	[firstaml_risk_level] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_99_firstaml_case_details] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_99_firstaml_create_case](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[firstaml_create_case] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_99_firstaml_create_case] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[dc_99_trustdetails](
	[record_id] [int] NULL,
	[action_id] [int] NULL,
	[Appointor1] [nvarchar](max) NULL,
	[Appointor1address] [nvarchar](max) NULL,
	[Appointor2] [nvarchar](max) NULL,
	[Appointor2address] [nvarchar](max) NULL,
	[Beneficiary1] [nvarchar](max) NULL,
	[Beneficiary1address] [nvarchar](max) NULL,
	[Beneficiary2] [nvarchar](max) NULL,
	[Beneficiary2address] [nvarchar](max) NULL,
	[Director1ofTrusteeCompany] [nvarchar](max) NULL,
	[Director2ofTrusteeCompany] [nvarchar](max) NULL,
	[Guardian1] [nvarchar](max) NULL,
	[Guardian1address] [nvarchar](max) NULL,
	[Guardian2] [nvarchar](max) NULL,
	[Guardian2address] [nvarchar](max) NULL,
	[SettlorAddress] [nvarchar](max) NULL,
	[SettlorName] [nvarchar](max) NULL,
	[State] [nvarchar](max) NULL,
	[Trustee] [nvarchar](max) NULL,
	[TrusteeAddress] [nvarchar](max) NULL,
	[TrustName] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_dc_99_trustdetails] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[disbursement_entries](
	[disbursement_id] [int] NOT NULL,
	[template_id] [int] NULL,
	[template_description] [nvarchar](max) NULL,
	[action_id] [int] NULL,
	[disbursement_date] [date] NULL,
	[description] [nvarchar](max) NULL,
	[quantity] [numeric](18, 6) NULL,
	[uom_id] [int] NULL,
	[uom_description] [nvarchar](max) NULL,
	[unit_price] [numeric](18, 2) NULL,
	[unit_price_includes_tax] [char](1) NULL,
	[gst_code_id] [int] NULL,
	[gst_percentage] [numeric](18, 2) NULL,
	[gst_description] [nvarchar](max) NULL,
	[sale_purchase_id] [int] NULL,
	[sale_invoice_line_item_id] [int] NULL,
	[entered_by_participant_id] [int] NULL,
	[entered_timestamp] [datetime] NULL,
	[utbms_expense_code] [nvarchar](max) NULL,
	[is_written_off] [char](1) NULL,
	[write_off_metadata] [nvarchar](max) NULL,
 CONSTRAINT [PK_disbursement_entries] PRIMARY KEY CLUSTERED 
(
	[disbursement_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[divisions](
	[division_id] [int] NULL,
	[division_name] [nvarchar](max) NULL,
	[parent_division_id] [int] NULL,
	[department_of_division_id] [int] NULL,
	[participant_id] [int] NULL,
	[is_active] [char](1) NULL,
	[gst_months_in_period] [int] NULL,
	[gst_accounting_method] [nvarchar](max) NULL,
	[invoice_accounting_method] [nvarchar](max) NULL,
	[cash_accounting_method_natural_allocation_order] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_divisions] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[last_update](
	[date] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_last_update] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[participant_custom_data_values](
	[participant_id] [int] NULL,
	[is_company] [char](1) NULL,
	[display_name] [nvarchar](max) NULL,
	[participant_type_id] [int] NULL,
	[participant_type_name] [nvarchar](max) NULL,
	[field_name] [nvarchar](max) NULL,
	[field_value] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_participant_custom_data_values] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[participant_kpis](
	[participant_id] [int] NULL,
	[last_name] [nvarchar](max) NULL,
	[first_name] [nvarchar](max) NULL,
	[year] [nvarchar](max) NULL,
	[month] [nvarchar](max) NULL,
	[actual_hours] [numeric](18, 2) NULL,
	[billable_hours] [numeric](18, 2) NULL,
	[total_sales] [numeric](18, 2) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_participant_kpis] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[participant_relationships](
	[from_participant_id] [int] NULL,
	[from_name] [nvarchar](max) NULL,
	[to_participant_id] [int] NULL,
	[to_name] [nvarchar](max) NULL,
	[relationship] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_participant_relationships] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[participant_types](
	[participant_type_id] [int] NOT NULL,
	[participant_type_name] [nvarchar](max) NULL,
	[description] [nvarchar](max) NULL,
	[company_flag_value] [char](1) NULL,
	[tax_number_alias] [nvarchar](max) NULL,
 CONSTRAINT [PK_participant_types] PRIMARY KEY CLUSTERED 
(
	[participant_type_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[related_actions](
	[action_id] [int] NULL,
	[related_action_id] [int] NULL,
	[created_by_participant_id] [int] NULL,
	[created_timestamp] [datetime] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_related_actions] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[systemusers](
	[participant_id] [int] NULL,
	[is_company] [char](1) NULL,
	[first_name] [nvarchar](max) NULL,
	[last_name] [nvarchar](max) NULL,
	[company_name] [nvarchar](max) NULL,
	[display_name] [nvarchar](max) NULL,
	[occupation] [nvarchar](max) NULL,
	[city] [nvarchar](max) NULL,
	[state_province] [nvarchar](max) NULL,
	[post_code] [nvarchar](max) NULL,
	[country_id] [nvarchar](max) NULL,
	[system_role_id] [int] NULL,
	[system_role_name] [nvarchar](max) NULL,
	[description] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_systemusers] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[time_entries](
	[time_entry_id] [int] NOT NULL,
	[timekeeper_participant_id] [int] NULL,
	[timekeeper] [nvarchar](max) NULL,
	[division_id] [int] NULL,
	[timesheet_date] [date] NULL,
	[action_id] [int] NULL,
	[action_name] [nvarchar](max) NULL,
	[action_type_id] [int] NULL,
	[action_type_name] [nvarchar](max) NULL,
	[is_billable] [char](1) NULL,
	[actual_hours] [numeric](18, 2) NULL,
	[billable_hours] [numeric](18, 2) NULL,
	[utbms_activity_code] [nvarchar](max) NULL,
	[utbms_task_code] [nvarchar](max) NULL,
	[utbms_timekeeper_code] [nvarchar](max) NULL,
	[rate_id] [int] NULL,
	[rate_name] [nvarchar](max) NULL,
	[rate_unit_price] [numeric](18, 2) NULL,
	[rate_source] [nvarchar](max) NULL,
	[billable_amount] [numeric](18, 2) NULL,
	[sale_purchase_id] [int] NULL,
	[description] [nvarchar](max) NULL,
	[billing_behavior] [nvarchar](max) NULL,
	[quick_code] [nvarchar](max) NULL,
	[quick_code_description] [nvarchar](max) NULL,
	[is_written_off] [char](1) NULL,
	[write_off_metadata] [nvarchar](max) NULL,
 CONSTRAINT [PK_time_entries] PRIMARY KEY CLUSTERED 
(
	[time_entry_id] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[trust_entry_references](
	[entry_number] [int] NULL,
	[entry_type] [nvarchar](max) NULL,
	[reference_number] [int] NULL,
	[reference_type] [nvarchar](max) NULL,
	[reference_name] [nvarchar](max) NULL,
	[reference_string_value] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_trust_entry_references] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[trust_payments](
	[entry_number] [nvarchar](max) NULL,
	[trust_account_number] [nvarchar](max) NULL,
	[trust_account_name] [nvarchar](max) NULL,
	[action_id] [int] NULL,
	[action_memo] [nvarchar](max) NULL,
	[associated_participant_id] [int] NULL,
	[associated_participant_other] [nvarchar](max) NULL,
	[action_amount] [numeric](18, 2) NULL,
	[total_amount] [numeric](18, 2) NULL,
	[transaction_id] [int] NULL,
	[transaction_date] [date] NULL,
	[entered_by_participant_id] [int] NULL,
	[entered_by_timestamp] [datetime] NULL,
	[banked_date] [date] NULL,
	[payment_method] [nvarchar](max) NULL,
	[journal_memo] [nvarchar](max) NULL,
	[requested_by_participant_id] [int] NULL,
	[authorized_by_participant_id] [int] NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_trust_payments] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[trust_receipts](
	[entry_number] [nvarchar](max) NULL,
	[trust_account_number] [nvarchar](max) NULL,
	[trust_account_name] [nvarchar](max) NULL,
	[action_id] [int] NULL,
	[action_memo] [nvarchar](max) NULL,
	[associated_participant_id] [int] NULL,
	[associated_participant_other] [nvarchar](max) NULL,
	[action_amount] [numeric](18, 2) NULL,
	[total_amount] [numeric](18, 2) NULL,
	[transaction_id] [int] NULL,
	[transaction_date] [date] NULL,
	[entered_by_participant_id] [int] NULL,
	[entered_by_timestamp] [datetime] NULL,
	[payment_received_date] [date] NULL,
	[received_from_address] [nvarchar](max) NULL,
	[banked_date] [date] NULL,
	[payment_method] [nvarchar](max) NULL,
	[journal_memo] [nvarchar](max) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_trust_receipts] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

CREATE TABLE [dbo].[trust_receive_interests](
	[entry_number] [int] NULL,
	[trust_account_number] [nvarchar](max) NULL,
	[trust_account_name] [nvarchar](max) NULL,
	[action_id] [int] NULL,
	[action_memo] [nvarchar](max) NULL,
	[associated_participant_id] [int] NULL,
	[associated_participant_other] [nvarchar](max) NULL,
	[action_amount] [numeric](18, 2) NULL,
	[total_amount] [numeric](18, 2) NULL,
	[transaction_id] [int] NULL,
	[transaction_date] [date] NULL,
	[entered_by_participant_id] [int] NULL,
	[entered_by_timestamp] [datetime] NULL,
	[banked_date] [date] NULL,
	[net_amount] [numeric](18, 2) NULL,
	[tax_deduction] [numeric](18, 2) NULL,
	[administration_fee] [numeric](18, 2) NULL,
	[pk] [int] IDENTITY(1,1) NOT NULL,
 CONSTRAINT [PK_trust_receive_interests] PRIMARY KEY CLUSTERED 
(
	[pk] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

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
