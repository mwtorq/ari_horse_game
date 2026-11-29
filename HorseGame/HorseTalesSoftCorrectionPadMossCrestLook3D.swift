import SceneKit
import UIKit

/// Soft HT SoftCorrectionPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorrectionPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDDBlooms(on: root)
        addBDDStems(on: root)
        addBDDLeaves(on: root)
        addBDDBees(on: root)
        addBDDDew(on: root)
        addBDDGrass(on: root)
        addBDDButterfly(on: root)
        addBDDStone(on: root)
        addBDDSoil(on: root)
        addBDDCloth(on: root)
        addBDDBase(on: root)
        addBDDShadow(on: root)
        polishSoftCorrectionPadMossCrestMaterials(on: root)
    }

    private static func addBDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorrectionPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDDStems(on root: SCNNode) {
        if root.childNode(withName: "htBDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorrectionPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorrectionPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDDBees(on root: SCNNode) {
        if root.childNode(withName: "htBDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorrectionPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDDDew(on root: SCNNode) {
        if root.childNode(withName: "htBDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorrectionPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorrectionPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorrectionPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDDStone(on root: SCNNode) {
        if root.childNode(withName: "htBDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorrectionPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorrectionPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorrectionPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDDBase(on root: SCNNode) {
        if root.childNode(withName: "htBDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorrectionPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorrectionPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorrectionPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
