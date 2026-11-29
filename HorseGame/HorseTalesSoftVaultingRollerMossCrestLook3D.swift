import SceneKit
import UIKit

/// Soft HT SoftVaultingRollerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVaultingRollerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXBBlooms(on: root)
        addBXBStems(on: root)
        addBXBLeaves(on: root)
        addBXBBees(on: root)
        addBXBDew(on: root)
        addBXBGrass(on: root)
        addBXBButterfly(on: root)
        addBXBStone(on: root)
        addBXBSoil(on: root)
        addBXBCloth(on: root)
        addBXBBase(on: root)
        addBXBShadow(on: root)
        polishSoftVaultingRollerMossCrestMaterials(on: root)
    }

    private static func addBXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVaultingRollerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXBStems(on root: SCNNode) {
        if root.childNode(withName: "htBXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVaultingRollerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVaultingRollerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXBBees(on root: SCNNode) {
        if root.childNode(withName: "htBXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVaultingRollerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXBDew(on root: SCNNode) {
        if root.childNode(withName: "htBXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVaultingRollerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVaultingRollerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVaultingRollerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXBStone(on root: SCNNode) {
        if root.childNode(withName: "htBXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVaultingRollerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVaultingRollerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVaultingRollerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXBBase(on root: SCNNode) {
        if root.childNode(withName: "htBXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVaultingRollerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVaultingRollerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVaultingRollerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
