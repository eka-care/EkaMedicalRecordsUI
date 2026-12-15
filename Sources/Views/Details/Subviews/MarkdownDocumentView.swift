//
//  MarkdownDocumentView.swift
//  EkaMedicalRecordsUI
//

import SwiftUI
import MarkdownUI

/// Read-only viewer for markdown (.md) record files.
struct MarkdownDocumentView: View {
  let text: String

  var body: some View {
    ScrollView {
      Markdown(text)
        .markdownTheme(.records)
        .textSelection(.enabled)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .padding(.bottom, 32) // keep clear of the page indicator
    }
  }
}

extension MarkdownUI.Theme {
  /// GitHub theme (tables, headings) on system colours, so it follows Dynamic Type and dark mode.
  static let records = Theme.gitHub
    .text {
      ForegroundColor(Color(.label))
      BackgroundColor(nil)
      FontSize(16)
    }
}
