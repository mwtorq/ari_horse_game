import SceneKit
import UIKit

/// Soft HT SoftPastureGravelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureGravelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZVBlooms(on: root)
        addGZVStems(on: root)
        addGZVLeaves(on: root)
        addGZVBees(on: root)
        addGZVDew(on: root)
        addGZVGrass(on: root)
        addGZVButterfly(on: root)
        addGZVStone(on: root)
        addGZVSoil(on: root)
        addGZVCloth(on: root)
        addGZVBase(on: root)
        addGZVShadow(on: root)
        polishSoftPastureGravelBarnMossCrestMaterials(on: root)
    }

    private static func addGZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureGravelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZVStems(on root: SCNNode) {
        if root.childNode(withName: "htGZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureGravelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureGravelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZVBees(on root: SCNNode) {
        if root.childNode(withName: "htGZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureGravelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZVDew(on root: SCNNode) {
        if root.childNode(withName: "htGZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureGravelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureGravelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureGravelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZVStone(on root: SCNNode) {
        if root.childNode(withName: "htGZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureGravelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureGravelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureGravelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZVBase(on root: SCNNode) {
        if root.childNode(withName: "htGZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureGravelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureGravelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureGravelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
