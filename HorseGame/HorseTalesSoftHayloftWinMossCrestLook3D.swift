import SceneKit
import UIKit

/// Soft HT SoftHayloftWinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftWinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTBBlooms(on: root)
        addGTBStems(on: root)
        addGTBLeaves(on: root)
        addGTBBees(on: root)
        addGTBDew(on: root)
        addGTBGrass(on: root)
        addGTBButterfly(on: root)
        addGTBStone(on: root)
        addGTBSoil(on: root)
        addGTBCloth(on: root)
        addGTBBase(on: root)
        addGTBShadow(on: root)
        polishSoftHayloftWinMossCrestMaterials(on: root)
    }

    private static func addGTBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftWinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTBStems(on root: SCNNode) {
        if root.childNode(withName: "htGTBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftWinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftWinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTBBees(on root: SCNNode) {
        if root.childNode(withName: "htGTBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftWinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTBDew(on root: SCNNode) {
        if root.childNode(withName: "htGTBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftWinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftWinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftWinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTBStone(on root: SCNNode) {
        if root.childNode(withName: "htGTBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftWinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftWinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftWinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTBBase(on root: SCNNode) {
        if root.childNode(withName: "htGTBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftWinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayloftWinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftWinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
