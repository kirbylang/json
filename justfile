mkdir-build:
    mkdir -p build

build: mkdir-build
    krb build bin/main.krb -o build/krb-json
