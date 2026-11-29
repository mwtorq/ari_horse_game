import SceneKit
import UIKit

/// Soft HT SoftMartinGourdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartinGourdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSBBlooms(on: root)
        addDSBStems(on: root)
        addDSBLeaves(on: root)
        addDSBBees(on: root)
        addDSBDew(on: root)
        addDSBGrass(on: root)
        addDSBButterfly(on: root)
        addDSBStone(on: root)
        addDSBSoil(on: root)
        addDSBCloth(on: root)
        addDSBBase(on: root)
        addDSBShadow(on: root)
        polishSoftMartinGourdMossCrestMaterials(on: root)
    }

    private static func addDSBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartinGourdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSBStems(on root: SCNNode) {
        if root.childNode(withName: "htDSBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartinGourdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartinGourdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSBBees(on root: SCNNode) {
        if root.childNode(withName: "htDSBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartinGourdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSBDew(on root: SCNNode) {
        if root.childNode(withName: "htDSBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartinGourdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartinGourdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartinGourdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSBStone(on root: SCNNode) {
        if root.childNode(withName: "htDSBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartinGourdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartinGourdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartinGourdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSBBase(on root: SCNNode) {
        if root.childNode(withName: "htDSBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartinGourdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartinGourdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartinGourdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
