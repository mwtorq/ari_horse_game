import Foundation
import ModelIO
import SceneKit
import SceneKit.ModelIO
import UIKit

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

    static func texture(named name: String, subdirectory: String? = nil) -> UIImage? {
        if let url = bundleURL(name: name, ext: "png", subdirectory: subdirectory) {
            return UIImage(contentsOfFile: url.path)
        }
        // Morgan coat/eye/hair packs live under Models/morgan_tex
        if let url = bundleURL(name: name, ext: "png", subdirectory: "morgan_tex") {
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
        // USDZ preferred — preserves vertex colors + embedded textures from the web bake.
        if url.pathExtension.lowercased() == "usdz" || url.pathExtension.lowercased() == "scn" {
            if let scene = try? SCNScene(url: url, options: nil) {
                let root = SCNNode()
                root.name = url.deletingPathExtension().lastPathComponent
                for child in scene.rootNode.childNodes {
                    root.addChildNode(child.clone())
                }
                guard !root.childNodes.isEmpty else { return nil }
                ensureLitMaterials(on: root)
                return root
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
        let result: SCNNode?
        if root.childNodes.count == 1, let only = root.childNodes.first, only.geometry == nil {
            result = only
        } else {
            result = root.childNodes.isEmpty ? nil : root
        }
        if let result {
            ensureLitMaterials(on: result)
        }
        return result
    }

    /// Keep authored maps/vertex colors; force soft PBR (Horse Tales satin, not plastic).
    private static func ensureLitMaterials(on root: SCNNode) {
        let softCoat: (SCNMaterial) -> Void = { mat in
            if mat.lightingModel == .constant {
                mat.lightingModel = .physicallyBased
            }
            // Kill plastic specular — matte organic ranch coat
            mat.lightingModel = .lambert
            mat.roughness.contents = NSNumber(value: 0.98)
            mat.metalness.contents = NSNumber(value: 0.0)
            mat.shininess = 0.005
            mat.locksAmbientWithDiffuse = true
            mat.fresnelExponent = 0.28
        }
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            for mat in geo.materials { softCoat(mat) }
            node.castsShadow = true
        }
        if let geo = root.geometry {
            for mat in geo.materials { softCoat(mat) }
        }
    }
}
