import SceneKit
import UIKit

/// Soft HT SoftCouplingAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCouplingAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENDBlooms(on: root)
        addENDStems(on: root)
        addENDLeaves(on: root)
        addENDBees(on: root)
        addENDDew(on: root)
        addENDGrass(on: root)
        addENDButterfly(on: root)
        addENDStone(on: root)
        addENDSoil(on: root)
        addENDCloth(on: root)
        addENDBase(on: root)
        addENDShadow(on: root)
        polishSoftCouplingAirMossCrestMaterials(on: root)
    }

    private static func addENDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCouplingAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENDStems(on root: SCNNode) {
        if root.childNode(withName: "htENDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCouplingAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCouplingAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENDBees(on root: SCNNode) {
        if root.childNode(withName: "htENDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCouplingAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENDDew(on root: SCNNode) {
        if root.childNode(withName: "htENDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCouplingAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENDGrass(on root: SCNNode) {
        if root.childNode(withName: "htENDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCouplingAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCouplingAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENDStone(on root: SCNNode) {
        if root.childNode(withName: "htENDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCouplingAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENDSoil(on root: SCNNode) {
        if root.childNode(withName: "htENDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCouplingAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENDCloth(on root: SCNNode) {
        if root.childNode(withName: "htENDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCouplingAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENDBase(on root: SCNNode) {
        if root.childNode(withName: "htENDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCouplingAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENDShadow(on root: SCNNode) {
        if root.childNode(withName: "htENDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCouplingAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCouplingAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
