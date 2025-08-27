//
//  LinkTextViewApp.swift
//  LinkTextView
//
//  Created by Yuki Sasaki on 2025/08/26.
//

import SwiftUI

@main
struct LinkTextViewApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
