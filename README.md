# redcell-io-demo-service

A small HTTP service used to exercise the platform's delivery path end to
end. It has no dependencies outside the Python standard library.

## Endpoints

- `GET /healthz` — returns `200 {"status": "ok"}`.
- `GET /version` — returns `200 {"version": "<value of APP_VERSION, or "dev">"}`.
- Any other path — returns `404 {"error": "not found"}`.

## Running the tests

```
python -m unittest discover -s tests -v
```

## How it is delivered

A merge to `main` runs:

1. `ci-python.yml` — runs the test suite.
2. `build-image.yml` — builds the container image, pushes it to
   `ghcr.io/redcell-io-org/redcell-io-demo-service`, signs it keylessly with
   cosign, and outputs the image digest.
3. `promote-dev.yml` — opens a pull request against the
   `redcell-io-gitops` repository that sets the `dev` overlay's image to
   that digest.

A human reviews and merges the promotion pull request; Argo CD then syncs
the change into the cluster. See `redcell-io-platform-workflows` for the
shared workflow definitions and `redcell-io-gitops` for the deployment
configuration.
