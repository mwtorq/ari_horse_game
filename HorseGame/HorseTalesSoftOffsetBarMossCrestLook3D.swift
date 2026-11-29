import SceneKit
import UIKit

/// Soft HT SoftOffsetBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOffsetBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBBBlooms(on: root)
        addDBBStems(on: root)
        addDBBLeaves(on: root)
        addDBBBees(on: root)
        addDBBDew(on: root)
        addDBBGrass(on: root)
        addDBBButterfly(on: root)
        addDBBStone(on: root)
        addDBBSoil(on: root)
        addDBBCloth(on: root)
        addDBBBase(on: root)
        addDBBShadow(on: root)
        polishSoftOffsetBarMossCrestMaterials(on: root)
    }

    private static func addDBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOffsetBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBBStems(on root: SCNNode) {
        if root.childNode(withName: "htDBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOffsetBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOffsetBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBBBees(on root: SCNNode) {
        if root.childNode(withName: "htDBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOffsetBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBBDew(on root: SCNNode) {
        if root.childNode(withName: "htDBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOffsetBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOffsetBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOffsetBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBBStone(on root: SCNNode) {
        if root.childNode(withName: "htDBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOffsetBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOffsetBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOffsetBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBBBase(on root: SCNNode) {
        if root.childNode(withName: "htDBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOffsetBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOffsetBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOffsetBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
