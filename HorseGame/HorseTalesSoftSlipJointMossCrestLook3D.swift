import SceneKit
import UIKit

/// Soft HT SoftSlipJointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlipJointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWYBlooms(on: root)
        addCWYStems(on: root)
        addCWYLeaves(on: root)
        addCWYBees(on: root)
        addCWYDew(on: root)
        addCWYGrass(on: root)
        addCWYButterfly(on: root)
        addCWYStone(on: root)
        addCWYSoil(on: root)
        addCWYCloth(on: root)
        addCWYBase(on: root)
        addCWYShadow(on: root)
        polishSoftSlipJointMossCrestMaterials(on: root)
    }

    private static func addCWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlipJointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWYStems(on root: SCNNode) {
        if root.childNode(withName: "htCWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlipJointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlipJointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWYBees(on root: SCNNode) {
        if root.childNode(withName: "htCWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlipJointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWYDew(on root: SCNNode) {
        if root.childNode(withName: "htCWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlipJointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlipJointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlipJointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWYStone(on root: SCNNode) {
        if root.childNode(withName: "htCWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlipJointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipJointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipJointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWYBase(on root: SCNNode) {
        if root.childNode(withName: "htCWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipJointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipJointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlipJointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
