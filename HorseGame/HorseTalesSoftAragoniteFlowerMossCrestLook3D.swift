import SceneKit
import UIKit

/// Soft HT SoftAragoniteFlowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAragoniteFlowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOgyBlooms(on: root)
        addOgyStems(on: root)
        addOgyLeaves(on: root)
        addOgyBees(on: root)
        addOgyDew(on: root)
        addOgyGrass(on: root)
        addOgyButterfly(on: root)
        addOgyStone(on: root)
        addOgySoil(on: root)
        addOgyCloth(on: root)
        addOgyBase(on: root)
        addOgyShadow(on: root)
        polishSoftAragoniteFlowerMossCrestMaterials(on: root)
    }

    private static func addOgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAragoniteFlowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOgyStems(on root: SCNNode) {
        if root.childNode(withName: "htOgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAragoniteFlowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAragoniteFlowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOgyBees(on root: SCNNode) {
        if root.childNode(withName: "htOgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAragoniteFlowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOgyDew(on root: SCNNode) {
        if root.childNode(withName: "htOgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAragoniteFlowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htOgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAragoniteFlowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAragoniteFlowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOgyStone(on root: SCNNode) {
        if root.childNode(withName: "htOgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAragoniteFlowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOgySoil(on root: SCNNode) {
        if root.childNode(withName: "htOgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAragoniteFlowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htOgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAragoniteFlowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOgyBase(on root: SCNNode) {
        if root.childNode(withName: "htOgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAragoniteFlowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htOgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOgyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAragoniteFlowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAragoniteFlowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
