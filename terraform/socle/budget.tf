variable "email" {
  type = string
}

# Prévient quand tu as consommé 5 $ dans le mois, crédits non déduits
resource "aws_budgets_budget" "lab" {
  name         = "lab"
  budget_type  = "COST"
  time_unit    = "MONTHLY"
  limit_amount = "10"
  limit_unit   = "USD"
  cost_types {
    include_credit = false
  }
  notification {
    notification_type          = "ACTUAL"
    comparison_operator        = "GREATER_THAN"
    threshold                  = 50
    threshold_type             = "PERCENTAGE"
    subscriber_email_addresses = [var.email]
  }
}
