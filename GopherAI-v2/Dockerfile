FROM --platform=linux/amd64 golang:1.24-alpine AS builder
WORKDIR /app

# fetch dependencies and build
COPY go.mod go.sum ./
RUN apk add --no-cache git ca-certificates
RUN go env -w GOPROXY=https://proxy.golang.org
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -o /gopherai ./main.go

FROM alpine:3.18
RUN apk add --no-cache ca-certificates
COPY --from=builder /gopherai /usr/local/bin/gopherai
WORKDIR /app
EXPOSE 9090
ENV GIN_MODE=release
CMD ["/usr/local/bin/gopherai"]
