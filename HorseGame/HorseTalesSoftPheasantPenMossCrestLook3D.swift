import SceneKit
import UIKit

/// Soft HT SoftPheasantPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPheasantPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNDBlooms(on: root)
        addBNDStems(on: root)
        addBNDLeaves(on: root)
        addBNDBees(on: root)
        addBNDDew(on: root)
        addBNDGrass(on: root)
        addBNDButterfly(on: root)
        addBNDStone(on: root)
        addBNDSoil(on: root)
        addBNDCloth(on: root)
        addBNDBase(on: root)
        addBNDShadow(on: root)
        polishSoftPheasantPenMossCrestMaterials(on: root)
    }

    private static func addBNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPheasantPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNDStems(on root: SCNNode) {
        if root.childNode(withName: "htBNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPheasantPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPheasantPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNDBees(on root: SCNNode) {
        if root.childNode(withName: "htBNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPheasantPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNDDew(on root: SCNNode) {
        if root.childNode(withName: "htBNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPheasantPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPheasantPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPheasantPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNDStone(on root: SCNNode) {
        if root.childNode(withName: "htBNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPheasantPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNDBase(on root: SCNNode) {
        if root.childNode(withName: "htBNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPheasantPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPheasantPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
