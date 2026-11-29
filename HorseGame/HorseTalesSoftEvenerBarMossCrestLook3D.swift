import SceneKit
import UIKit

/// Soft HT SoftEvenerBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEvenerBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWDBlooms(on: root)
        addBWDStems(on: root)
        addBWDLeaves(on: root)
        addBWDBees(on: root)
        addBWDDew(on: root)
        addBWDGrass(on: root)
        addBWDButterfly(on: root)
        addBWDStone(on: root)
        addBWDSoil(on: root)
        addBWDCloth(on: root)
        addBWDBase(on: root)
        addBWDShadow(on: root)
        polishSoftEvenerBarMossCrestMaterials(on: root)
    }

    private static func addBWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEvenerBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWDStems(on root: SCNNode) {
        if root.childNode(withName: "htBWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEvenerBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEvenerBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWDBees(on root: SCNNode) {
        if root.childNode(withName: "htBWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEvenerBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWDDew(on root: SCNNode) {
        if root.childNode(withName: "htBWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEvenerBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEvenerBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEvenerBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWDStone(on root: SCNNode) {
        if root.childNode(withName: "htBWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEvenerBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEvenerBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEvenerBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWDBase(on root: SCNNode) {
        if root.childNode(withName: "htBWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEvenerBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEvenerBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEvenerBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
