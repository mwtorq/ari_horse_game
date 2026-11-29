import SceneKit
import UIKit

/// Soft HT SoftBlanketLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRBBlooms(on: root)
        addHRBStems(on: root)
        addHRBLeaves(on: root)
        addHRBBees(on: root)
        addHRBDew(on: root)
        addHRBGrass(on: root)
        addHRBButterfly(on: root)
        addHRBStone(on: root)
        addHRBSoil(on: root)
        addHRBCloth(on: root)
        addHRBBase(on: root)
        addHRBShadow(on: root)
        polishSoftBlanketLabelMossCrestMaterials(on: root)
    }

    private static func addHRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRBStems(on root: SCNNode) {
        if root.childNode(withName: "htHRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRBBees(on root: SCNNode) {
        if root.childNode(withName: "htHRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRBDew(on root: SCNNode) {
        if root.childNode(withName: "htHRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRBStone(on root: SCNNode) {
        if root.childNode(withName: "htHRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRBBase(on root: SCNNode) {
        if root.childNode(withName: "htHRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
