import Foundation
import ModelIO
import SceneKit

/// Loads authored meshes baked by `scripts/bake-ios-models.mjs` from the app bundle.
/// Prefers USDZ, then OBJ (Model I/O). Runtime SCNBox fallbacks live in the call sites.
enum BundledModel3D {
    /// Root node for a baked model (`morgan`, `rider`, `meadow_clump`, `tree`, `cloud_puff`).
    static func node(named name: String) -> SCNNode? {
        for ext in ["usdz", "obj"] {
            guard let url = bundleURL(name: name, ext: ext) else { continue }
            if let loaded = loadModelIO(url: url) {
                loaded.name = name
                return loaded
            }
        }
        return nil
    }

    static func texture(named name: String) -> UIImage? {
        if let url = bundleURL(name: name, ext: "png") {
            return UIImage(contentsOfFile: url.path)
        }
        return UIImage(named: name)
    }

    static var hasMorgan: Bool { bundleURL(name: "morgan", ext: "obj") != nil || bundleURL(name: "morgan", ext: "usdz") != nil }
    static var hasRider: Bool { bundleURL(name: "rider", ext: "obj") != nil || bundleURL(name: "rider", ext: "usdz") != nil }

    private static func bundleURL(name: String, ext: String) -> URL? {
        if let url = Bundle.main.url(forResource: name, withExtension: ext, subdirectory: "Models") {
            return url
        }
        return Bundle.main.url(forResource: name, withExtension: ext)
    }

    private static func loadModelIO(url: URL) -> SCNNode? {
        let asset = MDLAsset(url: url)
        asset.loadTextures()
        guard asset.count > 0 else { return nil }
        let scene = SCNScene(mdlAsset: asset)
        let root = SCNNode()
        root.name = url.deletingPathExtension().lastPathComponent
        for child in scene.rootNode.childNodes {
            root.addChildNode(child.clone())
        }
        // Flatten single-child wrappers from OBJ exporters
        if root.childNodes.count == 1, let only = root.childNodes.first, only.geometry == nil {
            return only
        }
        return root
    }
}
