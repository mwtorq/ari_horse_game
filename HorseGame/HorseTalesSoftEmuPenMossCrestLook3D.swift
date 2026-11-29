import SceneKit
import UIKit

/// Soft HT SoftEmuPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmuPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBODBlooms(on: root)
        addBODStems(on: root)
        addBODLeaves(on: root)
        addBODBees(on: root)
        addBODDew(on: root)
        addBODGrass(on: root)
        addBODButterfly(on: root)
        addBODStone(on: root)
        addBODSoil(on: root)
        addBODCloth(on: root)
        addBODBase(on: root)
        addBODShadow(on: root)
        polishSoftEmuPenMossCrestMaterials(on: root)
    }

    private static func addBODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmuPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBODStems(on root: SCNNode) {
        if root.childNode(withName: "htBODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmuPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmuPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBODBees(on root: SCNNode) {
        if root.childNode(withName: "htBODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmuPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBODDew(on root: SCNNode) {
        if root.childNode(withName: "htBODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmuPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBODGrass(on root: SCNNode) {
        if root.childNode(withName: "htBODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmuPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmuPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBODStone(on root: SCNNode) {
        if root.childNode(withName: "htBODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmuPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBODSoil(on root: SCNNode) {
        if root.childNode(withName: "htBODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmuPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBODCloth(on root: SCNNode) {
        if root.childNode(withName: "htBODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmuPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBODBase(on root: SCNNode) {
        if root.childNode(withName: "htBODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmuPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBODShadow(on root: SCNNode) {
        if root.childNode(withName: "htBODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBODShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmuPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmuPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
