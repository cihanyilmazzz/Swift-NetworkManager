# NetworkManager

A simple SwiftUI project demonstrating network requests in iOS using both **URLSession closures** and **async/await**. Fetches character data from the LOTR API and displays basic information like name and weapons.

---

## Features

- Fetch data using traditional `URLSession` with completion handlers  
- Fetch data using modern Swift **async/await** and a reusable `NetworkManager`  
- SwiftUI views with `@StateObject` and `@Published` for reactive UI updates  
- Codable model mapping JSON keys to Swift properties  

---

## API

The app uses the [LOTR API](https://lotrapi.co/) to fetch character data. Example endpoint:

https://lotrapi.co/api/v1/characters/1

## Usage

Using BasicURLSessionView

Demonstrates fetching data with a traditional URLSession completion handler:

BasicURLSessionView()

 - Fetches the character with id = 1 on view appear

 - Updates name and weapons on the UI

## Using NMView

Demonstrates fetching data using async/await with the reusable NetworkManager:

NMView()

- Fetches the character asynchronously on view appear using .task

- Stores the result in CharacterViewModel.character

- UI updates automatically with SwiftUI bindings

## License

MIT License © 2025 Cihan Yilmaz


---

If you want, I can also make a **more polished version with badges, screenshots, and a “demo” GIF section**, which usually makes a GitHub repo look more professional and appealing.  

Do you want me to create that enhanced version?
