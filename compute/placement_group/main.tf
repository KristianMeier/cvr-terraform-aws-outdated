resource "aws_placement_group" "spread_pg" {
  name     = "my-spread-placement-group"
  strategy = "spread"
}