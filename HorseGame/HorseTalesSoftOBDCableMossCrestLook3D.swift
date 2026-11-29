import SceneKit
import UIKit

/// Soft HT SoftOBDCableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOBDCableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDDBlooms(on: root)
        addEDDStems(on: root)
        addEDDLeaves(on: root)
        addEDDBees(on: root)
        addEDDDew(on: root)
        addEDDGrass(on: root)
        addEDDButterfly(on: root)
        addEDDStone(on: root)
        addEDDSoil(on: root)
        addEDDCloth(on: root)
        addEDDBase(on: root)
        addEDDShadow(on: root)
        polishSoftOBDCableMossCrestMaterials(on: root)
    }

    private static func addEDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOBDCableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDDStems(on root: SCNNode) {
        if root.childNode(withName: "htEDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOBDCableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOBDCableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDDBees(on root: SCNNode) {
        if root.childNode(withName: "htEDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOBDCableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDDDew(on root: SCNNode) {
        if root.childNode(withName: "htEDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOBDCableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOBDCableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOBDCableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDDStone(on root: SCNNode) {
        if root.childNode(withName: "htEDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOBDCableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOBDCableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOBDCableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDDBase(on root: SCNNode) {
        if root.childNode(withName: "htEDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOBDCableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOBDCableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOBDCableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
