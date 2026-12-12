// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(name: "Apiary",
                      platforms: [.macOS(.v15),
                                  .iOS(.v17)],
                      products: [.library(name: "Apiary",
                                          targets: ["Apiary"])],
                      dependencies: [.package(path: "../Deltille"),
                                     .package(url: "https://github.com/apple/swift-collections.git",
                                              branch: "main"),
                                     .package(url: "https://github.com/nicklockwood/Euclid.git",
                                              branch: "main")],
                      targets: [.target(name: "Apiary",
                                        dependencies: [.product(name: "Collections",
                                                                package: "swift-collections"),
                                                       "Deltille",
                                                       "Euclid"]),
                                .testTarget(name: "ApiaryTests",
                                            dependencies: ["Apiary",
                                                           "Deltille",
                                                           "Euclid"])])
