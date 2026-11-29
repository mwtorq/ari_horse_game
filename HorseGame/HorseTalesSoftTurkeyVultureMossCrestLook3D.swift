import SceneKit
import UIKit

/// Soft HT SoftTurkeyVultureMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurkeyVultureMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKDBlooms(on: root)
        addBKDStems(on: root)
        addBKDLeaves(on: root)
        addBKDBees(on: root)
        addBKDDew(on: root)
        addBKDGrass(on: root)
        addBKDButterfly(on: root)
        addBKDStone(on: root)
        addBKDSoil(on: root)
        addBKDCloth(on: root)
        addBKDBase(on: root)
        addBKDShadow(on: root)
        polishSoftTurkeyVultureMossCrestMaterials(on: root)
    }

    private static func addBKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurkeyVultureMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKDStems(on root: SCNNode) {
        if root.childNode(withName: "htBKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurkeyVultureMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurkeyVultureMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKDBees(on root: SCNNode) {
        if root.childNode(withName: "htBKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurkeyVultureMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKDDew(on root: SCNNode) {
        if root.childNode(withName: "htBKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurkeyVultureMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurkeyVultureMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurkeyVultureMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKDStone(on root: SCNNode) {
        if root.childNode(withName: "htBKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurkeyVultureMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyVultureMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyVultureMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKDBase(on root: SCNNode) {
        if root.childNode(withName: "htBKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyVultureMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkeyVultureMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurkeyVultureMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
