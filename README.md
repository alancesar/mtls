# mTLS

A minimal proof of concept for mutual TLS (mTLS) authentication in Go. It includes an HTTPS server that requires a
valid client certificate, a client that presents one, and a script to generate a local certificate authority (CA)
plus server and client certificates.

## How it Works

- `cert/generate.sh` creates a self-signed CA and uses it to issue a server certificate and a client certificate
  (both bound to `127.0.0.1`).
- `server/main.go` starts an HTTPS server on port `9090` that trusts the CA and requires every client to present a
  certificate signed by it (`tls.RequireAndVerifyClientCert`).
- `client/main.go` connects to the server using the client certificate/key pair and the CA to validate the server,
  then prints the response body.

If the handshake succeeds, the server responds with:

```json
{"handshake":"done"}
```

## Requirements

- [Go](https://go.dev/) 1.20+
- [OpenSSL](https://www.openssl.org/)

## Usage

1. Generate the CA, server, and client certificates:

   ```shell
   cd cert
   ./generate.sh
   cd ..
   ```

2. Start the server:

   ```shell
   go run ./server
   ```

3. In another terminal, run the client:

   ```shell
   go run ./client
   ```

Generated certificates and keys (`*.crt`, `*.key`, `*.csr`, `*.srl`) are ignored by git — rerun `generate.sh`
whenever you need a fresh set.

## References
- [What is mutual TLS (mTLS)?](https://www.cloudflare.com/learning/access-management/what-is-mutual-tls/)
- [mTLS Best Friend](https://mtls.run/)
- [How to mTLS in Golang](https://kofo.dev/how-to-mtls-in-golang)
- [A Tour of TLS](https://youtu.be/yzz3bcnWf7M?si=bZ9B15n-jyh1g410)
