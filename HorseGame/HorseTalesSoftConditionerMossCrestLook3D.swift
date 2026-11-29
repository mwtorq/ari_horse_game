import SceneKit
import UIKit

/// Soft HT SoftConditionerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConditionerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFOBlooms(on: root)
        addBFOStems(on: root)
        addBFOLeaves(on: root)
        addBFOBees(on: root)
        addBFODew(on: root)
        addBFOGrass(on: root)
        addBFOButterfly(on: root)
        addBFOStone(on: root)
        addBFOSoil(on: root)
        addBFOCloth(on: root)
        addBFOBase(on: root)
        addBFOShadow(on: root)
        polishSoftConditionerMossCrestMaterials(on: root)
    }

    private static func addBFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softConditionerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFOStems(on root: SCNNode) {
        if root.childNode(withName: "htBFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softConditionerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softConditionerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFOBees(on root: SCNNode) {
        if root.childNode(withName: "htBFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softConditionerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFODew(on root: SCNNode) {
        if root.childNode(withName: "htBFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softConditionerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softConditionerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softConditionerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFOStone(on root: SCNNode) {
        if root.childNode(withName: "htBFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softConditionerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConditionerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConditionerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFOBase(on root: SCNNode) {
        if root.childNode(withName: "htBFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConditionerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConditionerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConditionerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
