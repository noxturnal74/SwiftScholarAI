# ?? SwiftScholarAI - Swift & SwiftUI Scholarship Analyzer

SwiftScholarAI is a lightweight Swift Package Manager (SPM) library and SwiftUI interface designed for Apple platforms (iOS, macOS, watchOS, tvOS).

It replicates the core dashboard and matching logic of the ScholarAI platform in native Swift.

---

## ?? Top 5 Swift Repositories for Apple Developers

Here are the 5 best open-source Swift/SwiftUI repositories to learn from and clone:

1. **[swift-algorithm-club](https://github.com/kodecocodes/swift-algorithm-club)**:
   - *Description*: Algorithms and data structures in Swift, with explanations. An essential resource for understanding core Swift CS concepts.
2. **[SwiftUI-Kit](https://github.com/ivanvorobei/SwiftUI-Kit)**:
   - *Description*: A collection of SwiftUI components, templates, and layouts that simplify building Apple-like UI interfaces.
3. **[MovieSwiftUI](https://github.com/Dimillian/MovieSwiftUI)**:
   - *Description*: A complete movie discovery application built entirely in SwiftUI using Redux architecture.
4. **[Alamofire](https://github.com/Alamofire/Alamofire)**:
   - *Description*: The most popular elegant HTTP networking library in Swift. Crucial for understanding network wrappers.
5. **[Clipy](https://github.com/Clipy/Clipy)**:
   - *Description*: Clipboard extension app for macOS written in Swift. Great for learning macOS native development.

---

## ?? Project Structure

- `Package.swift`: Swift Package Manager configuration.
- `Sources/SwiftScholarAI/`:
  - `Scholarship.swift`: Model structure.
  - `ScholarshipStore.swift`: Observable state-management.
  - `DashboardView.swift`: SwiftUI landing dashboard view.
  - `ScholarshipDetailView.swift`: Scholarship details view.

---

## ?? How to Run in Xcode

1. Copy the `SwiftScholarAI` folder to your macOS machine.
2. Open **Xcode** (13.0+).
3. Select **File > Open** and choose the `SwiftScholarAI` directory (Xcode will automatically detect it as a Swift Package).
4. Add the `SwiftScholarAI` dependency to your iOS/macOS App Target.
5. In your App's main SwiftUI view, import and load the dashboard:
   ```swift
   import SwiftUI
   import SwiftScholarAI

   struct ContentView: View {
       var body: some View {
           DashboardView()
       }
   }
   ```
