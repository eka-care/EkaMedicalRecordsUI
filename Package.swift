// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "EkaMedicalRecordsUI",
  platforms: [
    .iOS(.v17),
    .macOS(.v10_15)
  ],
  products: [
    // Products define the executables and libraries a package produces, making them visible to other packages.
    .library(
      name: "EkaMedicalRecordsUI",
      targets: ["EkaMedicalRecordsUI"]),
  ],
  dependencies: [
    .package(url: "https://github.com/SnapKit/SnapKit.git", exact: Version(stringLiteral: "5.0.1")),
    .package(url: "https://github.com/SDWebImage/SDWebImageSwiftUI.git", from: "2.0.0"),
    .package(url: "git@github.com:eka-care/EkaMedicalRecordsCore.git", exact: "1.3.8"),
    .package(url: "git@github.com:eka-care/EkaUI.git", from: "1.0.5"),
    .package(url: "https://github.com/gonzalezreal/swift-markdown-ui", from: "2.4.1")
  ],
  targets: [
    .target(
      name: "EkaMedicalRecordsUI",
      dependencies: [
        .product(name: "SnapKit", package: "SnapKit"),
        .product(name: "SDWebImageSwiftUI", package: "SDWebImageSwiftUI"),
        .product(name: "EkaMedicalRecordsCore", package: "EkaMedicalRecordsCore"),
        .product(name: "EkaUI", package: "EkaUI"),
        .product(name: "MarkdownUI", package: "swift-markdown-ui"),
      ],
      resources: [
        .process("Resources")
      ]
    )
  ]
)
