import SceneKit
import UIKit

/// Soft HT SoftCoatSuppMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoatSuppMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTBBlooms(on: root)
        addBTBStems(on: root)
        addBTBLeaves(on: root)
        addBTBBees(on: root)
        addBTBDew(on: root)
        addBTBGrass(on: root)
        addBTBButterfly(on: root)
        addBTBStone(on: root)
        addBTBSoil(on: root)
        addBTBCloth(on: root)
        addBTBBase(on: root)
        addBTBShadow(on: root)
        polishSoftCoatSuppMossCrestMaterials(on: root)
    }

    private static func addBTBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoatSuppMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTBStems(on root: SCNNode) {
        if root.childNode(withName: "htBTBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoatSuppMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoatSuppMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTBBees(on root: SCNNode) {
        if root.childNode(withName: "htBTBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoatSuppMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTBDew(on root: SCNNode) {
        if root.childNode(withName: "htBTBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoatSuppMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoatSuppMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoatSuppMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTBStone(on root: SCNNode) {
        if root.childNode(withName: "htBTBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoatSuppMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatSuppMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatSuppMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTBBase(on root: SCNNode) {
        if root.childNode(withName: "htBTBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatSuppMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoatSuppMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoatSuppMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
