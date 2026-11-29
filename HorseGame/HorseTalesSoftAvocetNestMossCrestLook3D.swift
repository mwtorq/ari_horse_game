import SceneKit
import UIKit

/// Soft HT SoftAvocetNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAvocetNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMIBlooms(on: root)
        addBMIStems(on: root)
        addBMILeaves(on: root)
        addBMIBees(on: root)
        addBMIDew(on: root)
        addBMIGrass(on: root)
        addBMIButterfly(on: root)
        addBMIStone(on: root)
        addBMISoil(on: root)
        addBMICloth(on: root)
        addBMIBase(on: root)
        addBMIShadow(on: root)
        polishSoftAvocetNestMossCrestMaterials(on: root)
    }

    private static func addBMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAvocetNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMIStems(on root: SCNNode) {
        if root.childNode(withName: "htBMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAvocetNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAvocetNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMIBees(on root: SCNNode) {
        if root.childNode(withName: "htBMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAvocetNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMIDew(on root: SCNNode) {
        if root.childNode(withName: "htBMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAvocetNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAvocetNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAvocetNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMIStone(on root: SCNNode) {
        if root.childNode(withName: "htBMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAvocetNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMISoil(on root: SCNNode) {
        if root.childNode(withName: "htBMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAvocetNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMICloth(on root: SCNNode) {
        if root.childNode(withName: "htBMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAvocetNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMIBase(on root: SCNNode) {
        if root.childNode(withName: "htBMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAvocetNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAvocetNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAvocetNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
