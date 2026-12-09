mkdir-build:
    mkdir -p build

build: mkdir-build
    krb build bin/main.krb -o build/krb-json

# Run the tests
test *args: build
    ./scripts/tests.sh {{ args }}

# Update the test snapshots
test-update *args: build
    ./scripts/tests.sh --update {{ args }}

# Create a new E2E test: just new-test tests/run/dir/name.krb
new-test +paths:
    ./scripts/new-test.sh {{ paths }}
