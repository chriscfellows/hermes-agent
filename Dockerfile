# Use the official pre-built Nous Research Hermes Agent v1.0.0 image directly.
# Building all 6 stages (compiling SQLite 3.53.4 from C, 400+ Python wheels,
# full Chromium, and 3 pnpm/Electron frontends) from source exceeds Google Cloud
# Build's default worker timeout/memory and requires BuildKit (--link).
# Now that deployment is on GCP (bold-leads-platform) rather than Railway,
# the official image works directly without needing to strip VOLUME ["/opt/data"].
FROM nousresearch/hermes-agent:v1.0.0
