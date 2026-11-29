import SceneKit
import UIKit

/// Soft HT apiary accents at garden/orchard — hives, smoker, veil post, wildflowers, honey jars.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesApiaryLook3D {

    static func applyAll(on root: SCNNode) {
        addHiveBoxes(on: root)
        addSmokerStand(on: root)
        addVeilPost(on: root)
        addWildflowerRing(on: root)
        addHoneyJars(on: root)
        addHiveShade(on: root)
        addBeeBath(on: root)
        addApiarySign(on: root)
        polishApiaryMaterials(on: root)
    }

    // MARK: - Hives

    /// Soft stacked hive boxes.
    private static func addHiveBoxes(on root: SCNNode) {
        if root.childNode(withName: "htHiveBoxes", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHiveBoxes"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let hive = GeometryKit3D.beeHive(tiers: 2 + (i % 2))
            hive.position = SCNVector3(p.x + 8.0 + Float(i) * 1.4, 0, p.z + 3.0 + Float(i % 2) * 1.2)
            group.addChildNode(hive)
        }
        root.addChildNode(group)
    }

    // MARK: - Smoker

    /// Soft bee smoker on stand.
    private static func addSmokerStand(on root: SCNNode) {
        if root.childNode(withName: "htBeeSmoker", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeeSmoker"
        let p = WorldCoords3D.place(.orchard)
        let smoker = GeometryKit3D.beeSmoker()
        smoker.position = SCNVector3(p.x + 7.0, 0, p.z + 2.0)
        group.addChildNode(smoker)
        root.addChildNode(group)
    }

    // MARK: - Veil

    /// Soft veil / suit peg post.
    private static func addVeilPost(on root: SCNNode) {
        if root.childNode(withName: "htVeilPost", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htVeilPost"
        let p = WorldCoords3D.place(.orchard)
        let post = GeometryKit3D.veilPegPost()
        post.position = SCNVector3(p.x + 6.5, 0, p.z + 4.0)
        group.addChildNode(post)
        root.addChildNode(group)
    }

    // MARK: - Wildflowers

    /// Soft wildflower ring around hives.
    private static func addWildflowerRing(on root: SCNNode) {
        if root.childNode(withName: "htApiaryFlowers", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htApiaryFlowers"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<10 {
            let flower = GeometryKit3D.flowerTuft(scale: 0.7 + Float(i % 3) * 0.15)
            let a = Float(i) / 10 * .pi * 2
            flower.position = SCNVector3(p.x + 10.0 + cos(a) * 4.0, 0, p.z + 3.5 + sin(a) * 3.0)
            group.addChildNode(flower)
        }
        root.addChildNode(group)
    }

    // MARK: - Honey jars

    /// Soft honey jar shelf.
    private static func addHoneyJars(on root: SCNNode) {
        if root.childNode(withName: "htHoneyJars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHoneyJars"
        let p = WorldCoords3D.place(.orchard)
        let shelf = GeometryKit3D.honeyJarShelf()
        shelf.position = SCNVector3(p.x + 6.0, 1.0, p.z + 2.5)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Shade

    /// Soft hive shade cloth.
    private static func addHiveShade(on root: SCNNode) {
        if root.childNode(withName: "htHiveShade", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htHiveShade"
        let p = WorldCoords3D.place(.orchard)
        let shade = GeometryKit3D.shadeCloth()
        shade.scale = SCNVector3(0.7, 0.7, 0.7)
        shade.position = SCNVector3(p.x + 10.0, 2.2, p.z + 3.5)
        group.addChildNode(shade)
        root.addChildNode(group)
    }

    // MARK: - Bee bath

    /// Soft bee water bath.
    private static func addBeeBath(on root: SCNNode) {
        if root.childNode(withName: "htBeeBath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBeeBath"
        let p = WorldCoords3D.place(.orchard)
        let bath = GeometryKit3D.beeBath()
        bath.position = SCNVector3(p.x + 12.0, 0, p.z + 1.5)
        group.addChildNode(bath)
        root.addChildNode(group)
    }

    // MARK: - Sign

    /// Soft apiary caution sign.
    private static func addApiarySign(on root: SCNNode) {
        if root.childNode(withName: "htApiarySign", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htApiarySign"
        let p = WorldCoords3D.place(.orchard)
        let sign = GeometryKit3D.hangingMarketSign(index: 2)
        sign.position = SCNVector3(p.x + 5.5, 1.5, p.z + 5.0)
        group.addChildNode(sign)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft painted wood hives + warm honey — bright HT midday.
    private static func polishApiaryMaterials(on root: SCNNode) {
        let names = [
            "htHiveBoxes", "htBeeSmoker", "htVeilPost", "htApiaryFlowers",
            "htHoneyJars", "htHiveShade", "htBeeBath", "htApiarySign",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("honey") || n.contains("jar") {
                        mat.roughness.contents = NSNumber(value: 0.35)
                        mat.metalness.contents = NSNumber(value: 0.05)
                    } else if n.contains("metal") || n.contains("smoker") {
                        mat.roughness.contents = NSNumber(value: 0.5)
                        mat.metalness.contents = NSNumber(value: 0.4)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
