import SceneKit
import UIKit

/// Soft HT beach accents — dunes, umbrella, shells, pier posts, tide pools.
/// Sibling post-build only; never owns RanchSCNWorld densify or #43 biome configs.
enum HorseTalesBeachLook3D {

    static func applyAll(on root: SCNNode) {
        addSandDuneMounds(on: root)
        addBeachUmbrella(on: root)
        addShellScatter(on: root)
        addPierPostRow(on: root)
        addTidePoolDishes(on: root)
        addDriftFence(on: root)
        addBeachTowelCards(on: root)
        polishBeachMaterials(on: root)
    }

    // MARK: - Dunes

    /// Soft sand dune mounds — warm dry sand, never green turf.
    private static func addSandDuneMounds(on root: SCNNode) {
        if root.childNode(withName: "htSandDunes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htSandDunes"
        let p = WorldCoords3D.place(.beach)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.sandDune
        mat.roughness.contents = NSNumber(value: 0.95)
        mat.metalness.contents = NSNumber(value: 0.0)
        mat.multiply.contents = UIColor(red: 0.95, green: 0.90, blue: 0.78, alpha: 1)
        for i in 0..<6 {
            let dune = GeometryKit3D.hillMound(
                radius: CGFloat(2.2 + Double(i % 3) * 0.6),
                heightScale: Float(0.22 + Float(i % 2) * 0.06),
                material: mat
            )
            dune.position = SCNVector3(
                p.x + Float(i) * 3.5 - 8.0,
                -0.2,
                p.z - 2.5 - Float(i % 2) * 1.2
            )
            dune.name = "htDune-\(i)"
            dune.castsShadow = false
            group.addChildNode(dune)
        }
        root.addChildNode(group)
    }

    // MARK: - Umbrella

    /// Soft beach umbrella — ranch-neutral fabric, charming HT prop.
    private static func addBeachUmbrella(on root: SCNNode) {
        if root.childNode(withName: "htBeachUmbrella", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeachUmbrella"
        let p = WorldCoords3D.place(.beach)
        let umbrella = GeometryKit3D.beachUmbrella(
            color: UIColor(red: 0.22, green: 0.42, blue: 0.55, alpha: 1)
        )
        umbrella.position = SCNVector3(p.x + 2.0, 0, p.z + 1.0)
        group.addChildNode(umbrella)
        root.addChildNode(group)
    }

    // MARK: - Shells

    /// Soft shell scatter near wet sand — small charming discs.
    private static func addShellScatter(on root: SCNNode) {
        if root.childNode(withName: "htShellScatter", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htShellScatter"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<16 {
            let shell = GeometryKit3D.seashell()
            shell.position = SCNVector3(
                p.x + Float(i % 8) * 1.1 - 4.0,
                0.04,
                p.z + 2.8 + Float(i / 8) * 0.8 + sin(Float(i)) * 0.3
            )
            shell.eulerAngles.y = Float(i) * 0.7
            group.addChildNode(shell)
        }
        root.addChildNode(group)
    }

    // MARK: - Pier posts

    /// Soft weathered pier posts in a row — dry wood in water edge.
    private static func addPierPostRow(on root: SCNNode) {
        if root.childNode(withName: "htPierPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPierPosts"
        let p = WorldCoords3D.place(.beach)
        let mat = Materials3D.wood(UIColor(red: 0.48, green: 0.38, blue: 0.26, alpha: 1))
        for i in 0..<7 {
            let post = GeometryKit3D.fencePost(height: 1.8, radius: 0.08, material: mat)
            post.position = SCNVector3(p.x - 6.0 + Float(i) * 1.5, -0.3, p.z + 5.5)
            post.eulerAngles.z = Float(i % 3 - 1) * 0.04
            group.addChildNode(post)
            if i < 6 {
                let rail = GeometryKit3D.softRailBar(length: 1.4, radius: 0.045, material: mat)
                rail.position = SCNVector3(p.x - 5.25 + Float(i) * 1.5, 1.0, p.z + 5.5)
                group.addChildNode(rail)
            }
        }
        root.addChildNode(group)
    }

    // MARK: - Tide pools

    /// Soft tide pool dishes — contained bright HT water, never green ground.
    private static func addTidePoolDishes(on root: SCNNode) {
        if root.childNode(withName: "htTidePools", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTidePools"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let pool = GeometryKit3D.tidePool(radius: CGFloat(0.45 + Double(i % 2) * 0.15))
            pool.position = SCNVector3(
                p.x + Float(i) * 2.2 - 3.0,
                0.02,
                p.z + 3.8 + Float(i % 2) * 0.5
            )
            group.addChildNode(pool)
        }
        root.addChildNode(group)
    }

    // MARK: - Drift fence

    /// Soft weathered driftwood fence along dunes.
    private static func addDriftFence(on root: SCNNode) {
        if root.childNode(withName: "htDriftFence", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDriftFence"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let bay = GeometryKit3D.splitRailBay(
                width: 2.2,
                material: Materials3D.wood(UIColor(red: 0.62, green: 0.55, blue: 0.42, alpha: 1))
            )
            bay.position = SCNVector3(p.x + Float(i) * 2.3 - 5.0, 0, p.z - 1.0)
            bay.eulerAngles.y = 0.08 * Float(i % 3 - 1)
            group.addChildNode(bay)
        }
        root.addChildNode(group)
    }

    // MARK: - Towels

    /// Soft beach towel cards under umbrella — ranch-neutral stripes.
    private static func addBeachTowelCards(on root: SCNNode) {
        if root.childNode(withName: "htBeachTowels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeachTowels"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let towel = GeometryKit3D.beachTowel(
                color: [
                    UIColor(red: 0.22, green: 0.42, blue: 0.55, alpha: 1),
                    UIColor(red: 0.55, green: 0.35, blue: 0.22, alpha: 1),
                    UIColor(red: 0.32, green: 0.48, blue: 0.35, alpha: 1),
                ][i]
            )
            towel.position = SCNVector3(p.x + 1.2 + Float(i) * 0.9, 0.03, p.z + 0.5)
            towel.eulerAngles.y = Float(i) * 0.2 - 0.2
            group.addChildNode(towel)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft beach materials — dry sand, weathered wood, bright water pools.
    private static func polishBeachMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("beach") || name.contains("sand") || name.contains("dune")
                || name.contains("shell") || name.contains("pier") || name.contains("tide")
                || name.contains("towel") || name.contains("umbrella") || name.contains("drift") else { return }
            for mat in geo.materials {
                if name.contains("sand") || name.contains("dune") {
                    mat.lightingModel = .lambert
                    mat.roughness.contents = NSNumber(value: 0.96)
                    mat.metalness.contents = NSNumber(value: 0.0)
                } else if name.contains("tide") || name.contains("pool") || name.contains("water") {
                    mat.lightingModel = .physicallyBased
                    mat.roughness.contents = NSNumber(value: 0.18)
                    mat.metalness.contents = NSNumber(value: 0.3)
                    mat.multiply.contents = UIColor(red: 0.7, green: 0.88, blue: 1.0, alpha: 1)
                } else {
                    mat.lightingModel = .physicallyBased
                    mat.roughness.contents = NSNumber(value: 0.82)
                    mat.metalness.contents = NSNumber(value: 0.02)
                }
            }
        }
    }
}
