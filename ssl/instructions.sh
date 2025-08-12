#!/bin/bash

#Output files
#ca.key: Certificate Authority private key file
#ca.crt: Certificate Authority trust certificate
#server.key: Server private key, password protected
#server.csr: Server certificate signing request
#server.crt: Server certificate signed by CA
#server.pem: Conversion of server.key into a format gRPC likes

#Summary
#Private files: ca.key, server.key, server.pem, server.crt
#Share files: ca.crt, server.csr

#Changes these CN's to math your hosts in your environment if needed
SERVER_CN=localhost

#Step 1: Generate CA + Trust Certificate (ca.crt)
openssl genrsa -passout pass:1111 -des3 -out ca.key 4096
openssl req -passin pass:1111 -new -x509 -days 365 -key ca.key -out ca.crt -subj "//CN=${SERVER_CN}"

#Step 2: Generate the server private key (Server.key)
openssl genrsa -passout pass:1111 -des3 -out server.key 4096

#Step 3: Get a certificate signing request from CA(server.csr)
openssl req -passin pass:1111 -new -key server.key  -out server.csr -subj "//CN=${SERVER_CN}"

#Step 4: Sign the certificate with the CA we created - servert.crt
openssl x509 -req -passin pass:1111 -days 365 -in server.csr -CA ca.crt -CAkey ca.key -set_serial 01 -out server.crt

#Step 5: Convert the server certificate to .pem format - usable by gRPC
openssl pkcs8 -topk8 -nocrypt -passin pass:1111 -in server.key -out server.pem

