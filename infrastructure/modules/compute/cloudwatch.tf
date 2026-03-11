resource "aws_cloudwatch_log_group" "app_logs" {
  name              = "/credpal/app"
  retention_in_days = 7
}