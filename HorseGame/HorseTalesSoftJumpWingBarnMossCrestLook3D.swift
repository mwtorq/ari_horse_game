import SceneKit
import UIKit

/// Soft HT SoftJumpWingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpWingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDZBlooms(on: root)
        addHDZStems(on: root)
        addHDZLeaves(on: root)
        addHDZBees(on: root)
        addHDZDew(on: root)
        addHDZGrass(on: root)
        addHDZButterfly(on: root)
        addHDZStone(on: root)
        addHDZSoil(on: root)
        addHDZCloth(on: root)
        addHDZBase(on: root)
        addHDZShadow(on: root)
        polishSoftJumpWingBarnMossCrestMaterials(on: root)
    }

    private static func addHDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpWingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDZStems(on root: SCNNode) {
        if root.childNode(withName: "htHDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpWingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpWingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDZBees(on root: SCNNode) {
        if root.childNode(withName: "htHDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpWingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDZDew(on root: SCNNode) {
        if root.childNode(withName: "htHDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpWingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpWingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpWingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDZStone(on root: SCNNode) {
        if root.childNode(withName: "htHDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpWingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpWingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpWingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDZBase(on root: SCNNode) {
        if root.childNode(withName: "htHDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpWingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJumpWingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpWingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
