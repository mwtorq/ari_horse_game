import SceneKit
import UIKit

/// Soft HT SoftBadgePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNBBlooms(on: root)
        addJNBStems(on: root)
        addJNBLeaves(on: root)
        addJNBBees(on: root)
        addJNBDew(on: root)
        addJNBGrass(on: root)
        addJNBButterfly(on: root)
        addJNBStone(on: root)
        addJNBSoil(on: root)
        addJNBCloth(on: root)
        addJNBBase(on: root)
        addJNBShadow(on: root)
        polishSoftBadgePinBarnMossCrestMaterials(on: root)
    }

    private static func addJNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNBStems(on root: SCNNode) {
        if root.childNode(withName: "htJNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNBBees(on root: SCNNode) {
        if root.childNode(withName: "htJNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNBDew(on root: SCNNode) {
        if root.childNode(withName: "htJNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNBStone(on root: SCNNode) {
        if root.childNode(withName: "htJNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNBBase(on root: SCNNode) {
        if root.childNode(withName: "htJNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBadgePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
