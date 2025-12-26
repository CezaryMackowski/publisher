FROM golang:1.25 AS build-stage

WORKDIR /app

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o /publisher

FROM gcr.io/distroless/base-debian12 AS release-stage

WORKDIR /

COPY --from=build-stage /publisher /publisher

EXPOSE 80

USER nonroot:nonroot

ENTRYPOINT ["/publisher"]

FROM build-stage AS test-stage

RUN go test -v ./...