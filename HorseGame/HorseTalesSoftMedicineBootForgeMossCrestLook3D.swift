import SceneKit
import UIKit

/// Soft HT SoftMedicineBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedicineBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZWBlooms(on: root)
        addEZWStems(on: root)
        addEZWLeaves(on: root)
        addEZWBees(on: root)
        addEZWDew(on: root)
        addEZWGrass(on: root)
        addEZWButterfly(on: root)
        addEZWStone(on: root)
        addEZWSoil(on: root)
        addEZWCloth(on: root)
        addEZWBase(on: root)
        addEZWShadow(on: root)
        polishSoftMedicineBootForgeMossCrestMaterials(on: root)
    }

    private static func addEZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedicineBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZWStems(on root: SCNNode) {
        if root.childNode(withName: "htEZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedicineBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedicineBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZWBees(on root: SCNNode) {
        if root.childNode(withName: "htEZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedicineBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZWDew(on root: SCNNode) {
        if root.childNode(withName: "htEZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedicineBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedicineBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedicineBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZWStone(on root: SCNNode) {
        if root.childNode(withName: "htEZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedicineBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedicineBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedicineBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZWBase(on root: SCNNode) {
        if root.childNode(withName: "htEZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedicineBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMedicineBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedicineBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
