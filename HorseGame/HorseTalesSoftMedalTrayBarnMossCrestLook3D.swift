import SceneKit
import UIKit

/// Soft HT SoftMedalTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRDBlooms(on: root)
        addIRDStems(on: root)
        addIRDLeaves(on: root)
        addIRDBees(on: root)
        addIRDDew(on: root)
        addIRDGrass(on: root)
        addIRDButterfly(on: root)
        addIRDStone(on: root)
        addIRDSoil(on: root)
        addIRDCloth(on: root)
        addIRDBase(on: root)
        addIRDShadow(on: root)
        polishSoftMedalTrayBarnMossCrestMaterials(on: root)
    }

    private static func addIRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRDStems(on root: SCNNode) {
        if root.childNode(withName: "htIRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRDBees(on root: SCNNode) {
        if root.childNode(withName: "htIRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRDDew(on root: SCNNode) {
        if root.childNode(withName: "htIRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRDStone(on root: SCNNode) {
        if root.childNode(withName: "htIRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRDBase(on root: SCNNode) {
        if root.childNode(withName: "htIRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMedalTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
