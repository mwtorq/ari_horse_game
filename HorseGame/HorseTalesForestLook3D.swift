import SceneKit
import UIKit

/// Soft HT forest accents — understory, moss logs, mushrooms, canopy shafts, owl perch.
/// Sibling post-build only; never owns RanchSCNWorld densify or #43 biome configs.
enum HorseTalesForestLook3D {

    static func applyAll(on root: SCNNode) {
        addUnderstoryBushes(on: root)
        addMossyLogs(on: root)
        addMushroomClusters(on: root)
        addCanopyLightShafts(on: root)
        addOwlPerch(on: root)
        addForestStumpRing(on: root)
        addFernCarpet(on: root)
        polishForestMaterials(on: root)
    }

    // MARK: - Understory

    /// Soft understory foliage puffs between trees — cool HT greens.
    private static func addUnderstoryBushes(on root: SCNNode) {
        if root.childNode(withName: "htUnderstory", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htUnderstory"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<12 {
            let bush = GeometryKit3D.foliagePuff(
                radius: CGFloat(0.35 + Double(i % 3) * 0.1),
                material: Materials3D.foliage(UIColor(red: 0.28, green: 0.48, blue: 0.30, alpha: 1))
            )
            bush.position = SCNVector3(
                p.x + Float(i % 4) * 2.2 - 3.3,
                0.2,
                p.z + Float(i / 4) * 2.5 - 2.5
            )
            bush.scale = SCNVector3(1.0, 0.7, 1.0)
            group.addChildNode(bush)
        }
        root.addChildNode(group)
    }

    // MARK: - Mossy logs

    /// Soft fallen mossy logs — chunky charming, never cuboid.
    private static func addMossyLogs(on root: SCNNode) {
        if root.childNode(withName: "htMossyLogs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMossyLogs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let log = GeometryKit3D.mossyLog(length: CGFloat(1.4 + Double(i % 2) * 0.5))
            log.position = SCNVector3(
                p.x + Float(i) * 1.8 - 3.5,
                0.15,
                p.z + 3.0 + Float(i % 2) * 0.8
            )
            log.eulerAngles.y = Float(i) * 0.5
            group.addChildNode(log)
        }
        root.addChildNode(group)
    }

    // MARK: - Mushrooms

    /// Soft mushroom clusters — HT charm, ranch neutrals (cream/brown caps).
    private static func addMushroomClusters(on root: SCNNode) {
        if root.childNode(withName: "htMushrooms", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMushrooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let cluster = GeometryKit3D.mushroomCluster(count: 3 + i % 3)
            cluster.position = SCNVector3(
                p.x + Float(i % 4) * 2.0 - 3.0,
                0,
                p.z + Float(i / 4) * 2.5 - 1.0
            )
            group.addChildNode(cluster)
        }
        root.addChildNode(group)
    }

    // MARK: - Canopy shafts

    /// Soft canopy light shafts — painterly god-ray cards through trees.
    private static func addCanopyLightShafts(on root: SCNNode) {
        if root.childNode(withName: "htForestShafts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htForestShafts"
        let p = WorldCoords3D.place(.forest)
        let mat = SCNMaterial()
        mat.lightingModel = .constant
        mat.diffuse.contents = TextureFactory3D.godRayShaft
        mat.transparency = 0.22
        mat.isDoubleSided = true
        mat.writesToDepthBuffer = false
        mat.blendMode = .add
        for i in 0..<5 {
            let shaft = SCNNode(geometry: SCNPlane(width: 1.8, height: 8.0))
            shaft.geometry?.firstMaterial = mat
            shaft.position = SCNVector3(p.x + Float(i) * 2.0 - 4.0, 5.0, p.z)
            shaft.eulerAngles = SCNVector3(0.5, 0.1 * Float(i), 0)
            shaft.castsShadow = false
            group.addChildNode(shaft)
        }
        root.addChildNode(group)
    }

    // MARK: - Owl perch

    /// Soft owl perch silhouette on a branch stub — depth cue.
    private static func addOwlPerch(on root: SCNNode) {
        if root.childNode(withName: "htOwlPerch", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOwlPerch"
        let p = WorldCoords3D.place(.forest)
        let perch = GeometryKit3D.owlPerch()
        perch.position = SCNVector3(p.x + 2.5, 3.2, p.z - 1.5)
        group.addChildNode(perch)
        root.addChildNode(group)
    }

    // MARK: - Stump ring

    /// Soft stump ring clearing — chunky cut trunks.
    private static func addForestStumpRing(on root: SCNNode) {
        if root.childNode(withName: "htStumpRing", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htStumpRing"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let a = Float(i) / 6 * .pi * 2
            let stump = GeometryKit3D.treeStump()
            stump.position = SCNVector3(p.x + cos(a) * 3.5, 0, p.z + sin(a) * 3.5)
            stump.eulerAngles.y = a
            group.addChildNode(stump)
        }
        root.addChildNode(group)
    }

    // MARK: - Fern carpet

    /// Soft fern cards on forest floor — cool foliage, dry needles under.
    private static func addFernCarpet(on root: SCNNode) {
        if root.childNode(withName: "htFernCarpet", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htFernCarpet"
        let p = WorldCoords3D.place(.forest)
        let mat = SCNMaterial()
        mat.lightingModel = .lambert
        mat.diffuse.contents = TextureFactory3D.fernFrond
        mat.isDoubleSided = true
        mat.roughness.contents = NSNumber(value: 0.92)
        mat.multiply.contents = RanchPalette.htFoliageMultiply
        for i in 0..<10 {
            let fern = SCNNode(geometry: SCNPlane(width: 0.55, height: 0.7))
            fern.geometry?.firstMaterial = mat
            fern.position = SCNVector3(
                p.x + Float(i % 5) * 1.4 - 2.8,
                0.35,
                p.z + Float(i / 5) * 1.8 - 1.0
            )
            fern.eulerAngles.x = -0.3
            fern.eulerAngles.y = Float(i) * 0.6
            fern.castsShadow = false
            fern.name = "htFern-\(i)"
            group.addChildNode(fern)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft forest materials — cool foliage, dry bark, moss greens (not pond-green ground).
    private static func polishForestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let geo = node.geometry else { return }
            let name = (node.name ?? "").lowercased()
            guard name.contains("forest") || name.contains("moss") || name.contains("fern")
                || name.contains("mushroom") || name.contains("stump") || name.contains("log")
                || name.contains("understory") || name.contains("owl") else { return }
            for mat in geo.materials {
                if name.contains("moss") || name.contains("fern") || name.contains("foliage") {
                    mat.lightingModel = .lambert
                    mat.roughness.contents = NSNumber(value: 0.94)
                    if mat.multiply.contents == nil {
                        mat.multiply.contents = RanchPalette.htFoliageMultiply
                    }
                } else if name.contains("bark") || name.contains("log") || name.contains("stump") {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.0)
                } else {
                    mat.roughness.contents = NSNumber(value: 0.85)
                }
            }
        }
    }
}
