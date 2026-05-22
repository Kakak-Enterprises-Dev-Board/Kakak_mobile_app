FROM --platform=linux/amd64 ghcr.io/cirruslabs/flutter:stable

WORKDIR /app

COPY pubspec.* ./

RUN flutter pub get

COPY . .

RUN flutter build apk --release --no-shrink