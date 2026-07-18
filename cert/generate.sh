
openssl req -newkey rsa:2048 -nodes -x509 -days 365 -out ca.crt -keyout ca.key -addext 'subjectAltName = IP:127.0.0.1' -subj "/C=BR/ST=São Paulo/L=São Paulo/O=Some Company/OU=some-project/CN=127.0.0.1/"
openssl genrsa -out server.key 2048
openssl req -new -key server.key -out server.csr -addext 'subjectAltName = IP:127.0.0.1' -subj "/C=BR/ST=São Paulo/L=São Paulo/O=Some Company/OU=some-project/CN=127.0.0.1/"
openssl x509 -req -extfile <(printf "subjectAltName=IP:127.0.0.1") -in server.csr -CA ca.crt -CAkey ca.key -CAcreateserial -out server.crt -days 365 -sha256
openssl genrsa -out client.key 2048
openssl req -new -key client.key -out client.csr -addext 'subjectAltName = IP:127.0.0.1' -subj "/C=BR/ST=São Paulo/L=São Paulo/O=Some Company/OU=some-project/CN=127.0.0.1/"
openssl x509 -req -extfile <(printf "subjectAltName=IP:127.0.0.1") -in client.csr -CA ca.crt -CAkey ca.key -out client.crt -days 365 -sha256 -CAcreateserial
