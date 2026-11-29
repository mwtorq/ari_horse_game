import SceneKit
import UIKit

/// Soft HT SoftTeamHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeamHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYMBlooms(on: root)
        addBYMStems(on: root)
        addBYMLeaves(on: root)
        addBYMBees(on: root)
        addBYMDew(on: root)
        addBYMGrass(on: root)
        addBYMButterfly(on: root)
        addBYMStone(on: root)
        addBYMSoil(on: root)
        addBYMCloth(on: root)
        addBYMBase(on: root)
        addBYMShadow(on: root)
        polishSoftTeamHarnessMossCrestMaterials(on: root)
    }

    private static func addBYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeamHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYMStems(on root: SCNNode) {
        if root.childNode(withName: "htBYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeamHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeamHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYMBees(on root: SCNNode) {
        if root.childNode(withName: "htBYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeamHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYMDew(on root: SCNNode) {
        if root.childNode(withName: "htBYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeamHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeamHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeamHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYMStone(on root: SCNNode) {
        if root.childNode(withName: "htBYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeamHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTeamHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTeamHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYMBase(on root: SCNNode) {
        if root.childNode(withName: "htBYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTeamHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTeamHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeamHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
