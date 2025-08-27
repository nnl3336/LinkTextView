//
//  ContentView.swift
//  LinkTextView
//
//  Created by Yuki Sasaki on 2025/08/26.
//

import SwiftUI
import CoreData
import UIKit



// MARK: - SwiftUI UITextView ラッパー
struct LinkTextView: UIViewRepresentable {
    @Binding var text: String
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.isEditable = true
        textView.isSelectable = true
        textView.delegate = context.coordinator
        textView.isScrollEnabled = true
        textView.alwaysBounceVertical = true
        textView.backgroundColor = .clear
        
        // キーボード上のツールバー
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let copyButton = UIBarButtonItem(
            image: UIImage(systemName: "doc.on.doc"),
            style: .plain,
            target: context.coordinator,
            action: #selector(context.coordinator.copyText)
        )
        toolbar.items = [flexibleSpace, copyButton]
        textView.inputAccessoryView = toolbar
        textView.keyboardDismissMode = .onDrag
        
        return textView
    }
    
    func updateUIView(_ uiView: UITextView, context: Context) {
        let attributed = NSMutableAttributedString.withLinkDetection(from: text)
        uiView.attributedText = attributed
    }
    
    // MARK: - Coordinator
    class Coordinator: NSObject, UITextViewDelegate {
        var parent: LinkTextView
        
        init(_ parent: LinkTextView) {
            self.parent = parent
        }
        
        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.text
        }
        
        func textView(_ textView: UITextView,
                      shouldInteractWith URL: URL,
                      in characterRange: NSRange,
                      interaction: UITextItemInteraction) -> Bool {
            // タップで Safari を開く
            UIApplication.shared.open(URL)
            return false // UITextView のデフォルト動作はキャンセル
        }
        
        @objc func copyText() {
            UIPasteboard.general.string = parent.text
        }
    }
}

// MARK: - 使用例
struct ContentView: View {
    @State private var text = "こちらはリンクです: https://www.apple.com"
    
    var body: some View {
        LinkTextView(text: $text)
            .frame(height: 200)
            .padding()
            .border(Color.gray)
    }
}
