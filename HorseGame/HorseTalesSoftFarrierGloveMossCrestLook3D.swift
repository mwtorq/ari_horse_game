import SceneKit
import UIKit

/// Soft HT SoftFarrierGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNBBlooms(on: root)
        addHNBStems(on: root)
        addHNBLeaves(on: root)
        addHNBBees(on: root)
        addHNBDew(on: root)
        addHNBGrass(on: root)
        addHNBButterfly(on: root)
        addHNBStone(on: root)
        addHNBSoil(on: root)
        addHNBCloth(on: root)
        addHNBBase(on: root)
        addHNBShadow(on: root)
        polishSoftFarrierGloveMossCrestMaterials(on: root)
    }

    private static func addHNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNBStems(on root: SCNNode) {
        if root.childNode(withName: "htHNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNBBees(on root: SCNNode) {
        if root.childNode(withName: "htHNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNBDew(on root: SCNNode) {
        if root.childNode(withName: "htHNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNBStone(on root: SCNNode) {
        if root.childNode(withName: "htHNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNBBase(on root: SCNNode) {
        if root.childNode(withName: "htHNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
