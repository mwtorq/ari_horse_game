import Foundation
import ModelIO
import SceneKit
import SceneKit.ModelIO

/// Loads authored meshes from the app bundle (`Models/`).
/// Prefers USDZ, then OBJ via Model I/O (`SCNNode(mdlObject:)` from SceneKit.ModelIO).
enum BundledModel3D {
    /// Root node for a baked/imported model (`morgan`, `rider`, `meadow_clump`, `tree`, `cloud_puff`).
    static func node(named name: String, subdirectory: String? = nil) -> SCNNode? {
        for ext in ["usdz", "obj", "scn"] {
            guard let url = bundleURL(name: name, ext: ext, subdirectory: subdirectory) else { continue }
            if let loaded = loadModelIO(url: url) {
                loaded.name = name
                return loaded
            }
        }
        return nil
    }

    /// Kenney Fantasy Town modular barn pieces under `Models/barn_kit/`.
    static func barnKit(named name: String) -> SCNNode? {
        node(named: name, subdirectory: "barn_kit")
            ?? node(named: name, subdirectory: "Models/barn_kit")
    }

    static func texture(named name: String) -> UIImage? {
        if let url = bundleURL(name: name, ext: "png") {
            return UIImage(contentsOfFile: url.path)
        }
        return UIImage(named: name)
    }

    static var hasMorgan: Bool {
        bundleURL(name: "morgan", ext: "obj") != nil
            || bundleURL(name: "morgan", ext: "usdz") != nil
            || bundleURL(name: "morgan", ext: "glb") != nil
    }

    static var hasRider: Bool {
        bundleURL(name: "rider", ext: "obj") != nil
            || bundleURL(name: "rider", ext: "usdz") != nil
            || bundleURL(name: "rider", ext: "glb") != nil
    }

    private static func bundleURL(name: String, ext: String, subdirectory: String? = nil) -> URL? {
        if let subdirectory {
            let underModels = subdirectory.hasPrefix("Models") ? subdirectory : "Models/\(subdirectory)"
            if let url = Bundle.main.url(forResource: name, withExtension: ext, subdirectory: underModels) {
                return url
            }
            if let url = Bundle.main.url(forResource: name, withExtension: ext, subdirectory: subdirectory) {
                return url
            }
        }
        if let url = Bundle.main.url(forResource: name, withExtension: ext, subdirectory: "Models") {
            return url
        }
        return Bundle.main.url(forResource: name, withExtension: ext)
    }

    private static func loadModelIO(url: URL) -> SCNNode? {
        // USDZ can often be loaded directly by SceneKit
        if url.pathExtension.lowercased() == "usdz" || url.pathExtension.lowercased() == "scn" {
            if let scene = try? SCNScene(url: url, options: nil) {
                let root = SCNNode()
                root.name = url.deletingPathExtension().lastPathComponent
                for child in scene.rootNode.childNodes {
                    root.addChildNode(child.clone())
                }
                return root.childNodes.isEmpty ? nil : root
            }
        }

        let asset = MDLAsset(url: url)
        asset.loadTextures()
        guard asset.count > 0 else { return nil }

        let root = SCNNode()
        root.name = url.deletingPathExtension().lastPathComponent
        for i in 0..<asset.count {
            let obj = asset.object(at: i)
            let node = SCNNode(mdlObject: obj)
            root.addChildNode(node)
        }
        if root.childNodes.count == 1, let only = root.childNodes.first, only.geometry == nil {
            return only
        }
        return root.childNodes.isEmpty ? nil : root
    }
}
