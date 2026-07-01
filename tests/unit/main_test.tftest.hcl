# Unit Tests for tf-atom-cloudfront-oac-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:      terraform test -test-directory=tests/unit
# Run verbose:   terraform test -test-directory=tests/unit -verbose
#
# NOTE: Under a mock provider the CloudFront OAC `id`/`etag` are computed and
# unknown at plan time, so assertions target plan-KNOWN values only: the
# tf-label `id` string, the enabled pass-through, resource count, and the
# input pass-throughs.

mock_provider "aws" {}

variables {
  # tf-label identity
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module's own inputs
  origin_type      = "s3"
  signing_behavior = "always"
  description      = "OAC for eg-test-thing S3 origin"
}

# ---------------------------------------------------------------------------
# Test: enabled (default) creates exactly one OAC with the expected wiring
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "tf-label id should be 'eg-test-thing'."
  }

  assert {
    condition     = length(aws_cloudfront_origin_access_control.this) == 1
    error_message = "Exactly one OAC resource should be planned when enabled."
  }

  assert {
    condition     = aws_cloudfront_origin_access_control.this[0].name == "eg-test-thing"
    error_message = "OAC name should be the tf-label id 'eg-test-thing'."
  }

  assert {
    condition     = aws_cloudfront_origin_access_control.this[0].origin_access_control_origin_type == "s3"
    error_message = "OAC origin type should pass through var.origin_type ('s3')."
  }

  assert {
    condition     = aws_cloudfront_origin_access_control.this[0].signing_behavior == "always"
    error_message = "OAC signing behavior should pass through var.signing_behavior ('always')."
  }

  assert {
    condition     = aws_cloudfront_origin_access_control.this[0].signing_protocol == "sigv4"
    error_message = "OAC signing protocol should be 'sigv4'."
  }

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true by default."
  }
}

# ---------------------------------------------------------------------------
# Test: disabled creates nothing (count = 0), id output is null
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_cloudfront_origin_access_control.this) == 0
    error_message = "No OAC resource should be planned when enabled = false."
  }

  assert {
    condition     = output.id == null
    error_message = "id output should be null when the module is disabled."
  }

  assert {
    condition     = output.enabled == false
    error_message = "enabled output should be false when enabled = false."
  }
}
