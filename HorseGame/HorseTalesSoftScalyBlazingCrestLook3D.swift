import SceneKit
import UIKit

/// Soft HT SoftScalyBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScalyBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbcBlooms(on: root)
        addSbcStems(on: root)
        addSbcLeaves(on: root)
        addSbcBees(on: root)
        addSbcDew(on: root)
        addSbcGrass(on: root)
        addSbcButterfly(on: root)
        addSbcStone(on: root)
        addSbcSoil(on: root)
        addSbcCloth(on: root)
        addSbcBase(on: root)
        addSbcShadow(on: root)
        polishSoftScalyBlazingCrestMaterials(on: root)
    }

    private static func addSbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScalyBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbcStems(on root: SCNNode) {
        if root.childNode(withName: "htSbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScalyBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScalyBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbcBees(on root: SCNNode) {
        if root.childNode(withName: "htSbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScalyBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbcDew(on root: SCNNode) {
        if root.childNode(withName: "htSbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScalyBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScalyBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScalyBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbcStone(on root: SCNNode) {
        if root.childNode(withName: "htSbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScalyBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScalyBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScalyBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbcBase(on root: SCNNode) {
        if root.childNode(withName: "htSbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScalyBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScalyBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScalyBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
