import SceneKit
import UIKit

/// Soft HT SoftSweatRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBDBlooms(on: root)
        addBBDStems(on: root)
        addBBDLeaves(on: root)
        addBBDBees(on: root)
        addBBDDew(on: root)
        addBBDGrass(on: root)
        addBBDButterfly(on: root)
        addBBDStone(on: root)
        addBBDSoil(on: root)
        addBBDCloth(on: root)
        addBBDBase(on: root)
        addBBDShadow(on: root)
        polishSoftSweatRugMossCrestMaterials(on: root)
    }

    private static func addBBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBDStems(on root: SCNNode) {
        if root.childNode(withName: "htBBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBDBees(on root: SCNNode) {
        if root.childNode(withName: "htBBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBDDew(on root: SCNNode) {
        if root.childNode(withName: "htBBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBDStone(on root: SCNNode) {
        if root.childNode(withName: "htBBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSweatRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSweatRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBDBase(on root: SCNNode) {
        if root.childNode(withName: "htBBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSweatRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSweatRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
