import Config

# Configure your endpoint for development
config :original_career_assistance, OriginalCareerAssistanceWeb.Endpoint,
  # Binding to loopback ipv4 address prevents access from other machines.
  http: [ip: {127, 0, 0, 1}, port: 4000],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  watchers: [],
  secret_key_base: "lHhNqDwWd0PBJJlc6w0iqdTgLq6+iIwHbrR0MROQr50oOYYm+ykqO0AWd+j3tvCS"
