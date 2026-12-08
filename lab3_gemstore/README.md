# Lab 3 – GemStore (Flutter, Cubit)

Aplicație Flutter pentru laboratorul nr. 3 la Programarea aplicațiilor mobile: **State Management (Cubit)** și **programare asincronă**, cu arhitectură modulară și componente UI reutilizabile.

## Ce face
- Încarcă **asincron** catalogul dintr-un JSON din proiect (`assets/data/products.json`).
- Gestionează stările **Loading, Success, Empty, Error** (cu buton Retry).
- **Căutare** după nume, **filtrare** pe categorie, **sortare** (popularitate, preț ↑/↓, nume, rating).
- **Favorite**: adăugare/eliminare, salvate local (`shared_preferences`), ecran dedicat și badge cu număr.
- **Navigare** către pagina de detalii (galerie cu Hero, culori, mărimi, rating, recenzii).

## Arhitectură
```
lib/
  core/            tema aplicației
  data/models/     Product, Category, Review, ColorOption, RatingBreakdown
  data/repositories/  ProductRepository (încărcare async din JSON)
  logic/products/  ProductsCubit + ProductsState (sealed) + ProductSort
  logic/favorites/ FavoritesCubit (Set<String> de id-uri)
  presentation/screens/  HomeShell, Catalog, Favorites, ProductDetails
  presentation/widgets/  ProductCard, ProductGrid, SearchField, CategoryChips,
                         SortMenu, FavoriteButton, AppNetworkImage, Loading/Empty/ErrorView
```

## Demo stări
În ecranul Catalog, meniul ⋮ are „Simulează eroare” (arată starea Error, apoi Retry) și „Reîncarcă datele” (arată Loading). Categoria **Beauty** nu are produse și arată starea Empty.

## Rulare
```
flutter pub get
flutter run -d <emulator>
flutter test
```
Dacă build-ul Android pică cu „Could not close incremental caches” (proiect și pub cache pe discuri diferite), `kotlin.incremental=false` este deja setat în `android/gradle.properties`.

## Date
`assets/data/products.json` derivă din `lab v1.json` (8 produse unificate), la care s-au adăugat câmpurile `category`, `rating` și `popularity`.
