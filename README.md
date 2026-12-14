# Cocktail Guide

An iOS app to browse cocktail recipes and cook them step by step with a built-in timer.

**Team:** Adel Kikbay (Individual project)

## API

[TheCocktailDB](https://www.thecocktaildb.com/api.php) — free public API with cocktail recipes, ingredients, measures and photos.

Endpoints used:
- `search.php?f=m` — cocktails by first letter (default list)
- `search.php?s={name}` — search cocktails by name
- `images/ingredients/{name}-Medium.png` — ingredient photos for cooking steps

## Features

- Cocktail list loaded from the API with photos and alcoholic / non-alcoholic badge
- Cocktail detail screen: photo, category, glass, ingredients with measures, instructions
- Favorites saved with `UserDefaults`
- Step-by-step cooking mode with progress bar, ingredient photos and a countdown timer for shake / stir / blend / chill steps
- Modal filter screen: search by name, drink type, favorites only (data passed back with a custom delegate)
- Loading and error states

## Screenshots

| List | Loading | Error |
|---|---|---|
| ![List](Screenshots/list.png) | ![Loading](Screenshots/loading.png) | ![Error](Screenshots/error.png) |

| Detail | Cooking step | Cooking step with timer |
|---|---|---|
| ![Detail](Screenshots/detail.png) | ![Cooking](Screenshots/cooking.png) | ![Timer](Screenshots/timer.png) |

| Filters | Empty result | iPhone SE |
|---|---|---|
| ![Filters](Screenshots/filters.png) | ![Empty](Screenshots/empty.png) | ![SE](Screenshots/se.png) |

## Swift Packages

- **[Kingfisher](https://github.com/onevcat/Kingfisher)** (added with Swift Package Manager) — loads images from URLs, caches them in memory and on disk, shows a placeholder while loading, and cancels the download when a table cell is reused, so cells never show a wrong picture after scrolling.

## Architecture

- **Models** — `Cocktail` (Codable + CodingKeys), `CookingStep`, `DrinkTypeFilter` (enum)
- **Services** — `NetworkService` (URLSession), `FavoritesService` (UserDefaults), `StepBuilder` (turns a recipe into cooking steps)
- **ViewControllers** — list, detail, cooking mode, filter screens and the custom `CocktailCell`

UIKit + Storyboard, Auto Layout built in Storyboard only.

## How to run

1. Clone the repository
2. Open `CocktailGuide.xcodeproj` in Xcode
3. Wait for Swift Package Manager to fetch Kingfisher
4. Choose an iPhone simulator and press **Run** (⌘R)
