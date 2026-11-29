import SceneKit
import UIKit

/// Soft HT SoftBrazingRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrazingRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJBBlooms(on: root)
        addEJBStems(on: root)
        addEJBLeaves(on: root)
        addEJBBees(on: root)
        addEJBDew(on: root)
        addEJBGrass(on: root)
        addEJBButterfly(on: root)
        addEJBStone(on: root)
        addEJBSoil(on: root)
        addEJBCloth(on: root)
        addEJBBase(on: root)
        addEJBShadow(on: root)
        polishSoftBrazingRodMossCrestMaterials(on: root)
    }

    private static func addEJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrazingRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJBStems(on root: SCNNode) {
        if root.childNode(withName: "htEJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrazingRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrazingRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJBBees(on root: SCNNode) {
        if root.childNode(withName: "htEJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrazingRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJBDew(on root: SCNNode) {
        if root.childNode(withName: "htEJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrazingRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrazingRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrazingRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJBStone(on root: SCNNode) {
        if root.childNode(withName: "htEJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrazingRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrazingRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrazingRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJBBase(on root: SCNNode) {
        if root.childNode(withName: "htEJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrazingRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBrazingRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrazingRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
