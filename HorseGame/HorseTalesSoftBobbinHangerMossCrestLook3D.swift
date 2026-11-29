import SceneKit
import UIKit

/// Soft HT SoftBobbinHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEDBlooms(on: root)
        addKEDStems(on: root)
        addKEDLeaves(on: root)
        addKEDBees(on: root)
        addKEDDew(on: root)
        addKEDGrass(on: root)
        addKEDButterfly(on: root)
        addKEDStone(on: root)
        addKEDSoil(on: root)
        addKEDCloth(on: root)
        addKEDBase(on: root)
        addKEDShadow(on: root)
        polishSoftBobbinHangerMossCrestMaterials(on: root)
    }

    private static func addKEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEDStems(on root: SCNNode) {
        if root.childNode(withName: "htKEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEDBees(on root: SCNNode) {
        if root.childNode(withName: "htKEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEDDew(on root: SCNNode) {
        if root.childNode(withName: "htKEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEDStone(on root: SCNNode) {
        if root.childNode(withName: "htKEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEDBase(on root: SCNNode) {
        if root.childNode(withName: "htKEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBobbinHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
