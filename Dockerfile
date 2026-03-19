FROM harbor.devops.local:7581/devops/golang:1.21-alpine AS builder
WORKDIR /app
ENV GOPROXY=https://goproxy.cn,direct
ENV CGO_ENABLED=0
ENV GOOS=linux
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN go build -o goapp .

FROM harbor.devops.local:7581/devops/alpine:3.18
WORKDIR /app
COPY --from=builder /app/goapp .
EXPOSE 8080
CMD ["./goapp"]
