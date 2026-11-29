import SceneKit
import UIKit

/// Soft HT SoftPigeonPeaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPigeonPeaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADBBlooms(on: root)
        addADBStems(on: root)
        addADBLeaves(on: root)
        addADBBees(on: root)
        addADBDew(on: root)
        addADBGrass(on: root)
        addADBButterfly(on: root)
        addADBStone(on: root)
        addADBSoil(on: root)
        addADBCloth(on: root)
        addADBBase(on: root)
        addADBShadow(on: root)
        polishSoftPigeonPeaMossCrestMaterials(on: root)
    }

    private static func addADBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPigeonPeaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADBStems(on root: SCNNode) {
        if root.childNode(withName: "htADBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPigeonPeaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPigeonPeaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADBBees(on root: SCNNode) {
        if root.childNode(withName: "htADBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPigeonPeaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADBDew(on root: SCNNode) {
        if root.childNode(withName: "htADBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPigeonPeaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADBGrass(on root: SCNNode) {
        if root.childNode(withName: "htADBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPigeonPeaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPigeonPeaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADBStone(on root: SCNNode) {
        if root.childNode(withName: "htADBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPigeonPeaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADBSoil(on root: SCNNode) {
        if root.childNode(withName: "htADBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPigeonPeaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADBCloth(on root: SCNNode) {
        if root.childNode(withName: "htADBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPigeonPeaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADBBase(on root: SCNNode) {
        if root.childNode(withName: "htADBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPigeonPeaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADBShadow(on root: SCNNode) {
        if root.childNode(withName: "htADBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPigeonPeaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPigeonPeaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
