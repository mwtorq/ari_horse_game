import SceneKit
import UIKit

/// Soft HT SoftLidLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKADBlooms(on: root)
        addKADStems(on: root)
        addKADLeaves(on: root)
        addKADBees(on: root)
        addKADDew(on: root)
        addKADGrass(on: root)
        addKADButterfly(on: root)
        addKADStone(on: root)
        addKADSoil(on: root)
        addKADCloth(on: root)
        addKADBase(on: root)
        addKADShadow(on: root)
        polishSoftLidLabelMossCrestMaterials(on: root)
    }

    private static func addKADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKADStems(on root: SCNNode) {
        if root.childNode(withName: "htKADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKADBees(on root: SCNNode) {
        if root.childNode(withName: "htKADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKADDew(on root: SCNNode) {
        if root.childNode(withName: "htKADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKADGrass(on root: SCNNode) {
        if root.childNode(withName: "htKADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKADStone(on root: SCNNode) {
        if root.childNode(withName: "htKADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKADSoil(on root: SCNNode) {
        if root.childNode(withName: "htKADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKADCloth(on root: SCNNode) {
        if root.childNode(withName: "htKADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKADBase(on root: SCNNode) {
        if root.childNode(withName: "htKADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKADShadow(on root: SCNNode) {
        if root.childNode(withName: "htKADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKADShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
