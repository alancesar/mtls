package main

import (
	"crypto/tls"
	"crypto/x509"
	"log"
	"net/http"
	"os"
)

func main() {
	handler := http.NewServeMux()
	handler.HandleFunc("/", func(writer http.ResponseWriter, request *http.Request) {
		log.Println("request received")

		writer.Header().Set("Content-Type", "application/json")
		_, _ = writer.Write([]byte(`{"handshake":"done"}`))
	})

	caCertFile, err := os.ReadFile("./cert/ca.crt")
	if err != nil {
		log.Fatalf("error reading CA certificate: %v", err)
	}

	certPool := x509.NewCertPool()
	certPool.AppendCertsFromPEM(caCertFile)

	server := http.Server{
		Addr:    ":9090",
		Handler: handler,
		TLSConfig: &tls.Config{
			ClientAuth: tls.RequireAndVerifyClientCert,
			ClientCAs:  certPool,
			MinVersion: tls.VersionTLS12,
		},
	}

	if err := server.ListenAndServeTLS("./cert/server.crt", "./cert/server.key"); err != nil {
		log.Fatalf("error listening to port: %v", err)
	}
}
