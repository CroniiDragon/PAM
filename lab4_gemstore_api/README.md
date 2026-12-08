# GemStore – Lab 4 (REST API + Clean Architecture)

Aplicație Flutter (design din lab 3) care preia datele de la un API REST și le prelucrează prin serializare JSON.

- `GET https://test-api-jlbn.onrender.com/lab2026/v1/feed` – lista de produse
- `GET https://test-api-jlbn.onrender.com/lab2026/v1/feed/details` – detalii produs (serverul întoarce mereu p003)

> Serverul e pe Render (plan gratuit): prima cerere poate dura până la ~1 minut.

## Arhitectură
```
presentation  (screens, widgets, cubits)   -> depinde de domain
domain        (entities, repository contract, use cases)   -> Dart pur
data          (models JSON, remote data source, repository impl) -> implementează domain
core          (erori, temă)
```
Fluxul datelor: `Screen → Cubit → UseCase → Repository → RemoteDataSource → HTTP → JSON → Model.fromJson → Entity → State → UI`.
Erorile (rețea, timeout, server, parsare) devin `Failure` în repository și ajung în UI ca stare `Error` cu buton „Reîncearcă”.

## Rulare
```
flutter pub get
flutter run -d emulator-5554
flutter test
```
