import SceneKit
import UIKit

/// Soft HT SoftRetainingRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRetainingRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXBBlooms(on: root)
        addCXBStems(on: root)
        addCXBLeaves(on: root)
        addCXBBees(on: root)
        addCXBDew(on: root)
        addCXBGrass(on: root)
        addCXBButterfly(on: root)
        addCXBStone(on: root)
        addCXBSoil(on: root)
        addCXBCloth(on: root)
        addCXBBase(on: root)
        addCXBShadow(on: root)
        polishSoftRetainingRingMossCrestMaterials(on: root)
    }

    private static func addCXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRetainingRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXBStems(on root: SCNNode) {
        if root.childNode(withName: "htCXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRetainingRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRetainingRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXBBees(on root: SCNNode) {
        if root.childNode(withName: "htCXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRetainingRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXBDew(on root: SCNNode) {
        if root.childNode(withName: "htCXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRetainingRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRetainingRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRetainingRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXBStone(on root: SCNNode) {
        if root.childNode(withName: "htCXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRetainingRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRetainingRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRetainingRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXBBase(on root: SCNNode) {
        if root.childNode(withName: "htCXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRetainingRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRetainingRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRetainingRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
