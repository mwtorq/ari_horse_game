import SceneKit
import UIKit

/// Soft HT SoftVetKitScopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitScopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMBBlooms(on: root)
        addHMBStems(on: root)
        addHMBLeaves(on: root)
        addHMBBees(on: root)
        addHMBDew(on: root)
        addHMBGrass(on: root)
        addHMBButterfly(on: root)
        addHMBStone(on: root)
        addHMBSoil(on: root)
        addHMBCloth(on: root)
        addHMBBase(on: root)
        addHMBShadow(on: root)
        polishSoftVetKitScopeMossCrestMaterials(on: root)
    }

    private static func addHMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitScopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMBStems(on root: SCNNode) {
        if root.childNode(withName: "htHMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitScopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitScopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMBBees(on root: SCNNode) {
        if root.childNode(withName: "htHMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitScopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMBDew(on root: SCNNode) {
        if root.childNode(withName: "htHMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitScopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitScopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitScopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMBStone(on root: SCNNode) {
        if root.childNode(withName: "htHMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitScopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitScopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitScopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMBBase(on root: SCNNode) {
        if root.childNode(withName: "htHMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitScopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitScopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitScopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
