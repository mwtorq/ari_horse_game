import SceneKit
import UIKit

/// Soft HT SoftRollHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTBBlooms(on: root)
        addJTBStems(on: root)
        addJTBLeaves(on: root)
        addJTBBees(on: root)
        addJTBDew(on: root)
        addJTBGrass(on: root)
        addJTBButterfly(on: root)
        addJTBStone(on: root)
        addJTBSoil(on: root)
        addJTBCloth(on: root)
        addJTBBase(on: root)
        addJTBShadow(on: root)
        polishSoftRollHangerMossCrestMaterials(on: root)
    }

    private static func addJTBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTBStems(on root: SCNNode) {
        if root.childNode(withName: "htJTBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTBBees(on root: SCNNode) {
        if root.childNode(withName: "htJTBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTBDew(on root: SCNNode) {
        if root.childNode(withName: "htJTBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTBStone(on root: SCNNode) {
        if root.childNode(withName: "htJTBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTBBase(on root: SCNNode) {
        if root.childNode(withName: "htJTBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
