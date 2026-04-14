//
//  gropupe_valandvape_iosApp.swift
//  gropupe valandvape ios
//
//  Created by diabloblackdiamand on 15/04/2026.
//

import SwiftUI
import SwiftData

@main
struct gropupe_valandvape_iosApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
