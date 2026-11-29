import SceneKit
import UIKit

/// Soft HT SoftNumberPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMVBlooms(on: root)
        addIMVStems(on: root)
        addIMVLeaves(on: root)
        addIMVBees(on: root)
        addIMVDew(on: root)
        addIMVGrass(on: root)
        addIMVButterfly(on: root)
        addIMVStone(on: root)
        addIMVSoil(on: root)
        addIMVCloth(on: root)
        addIMVBase(on: root)
        addIMVShadow(on: root)
        polishSoftNumberPegBarnMossCrestMaterials(on: root)
    }

    private static func addIMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMVStems(on root: SCNNode) {
        if root.childNode(withName: "htIMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMVBees(on root: SCNNode) {
        if root.childNode(withName: "htIMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMVDew(on root: SCNNode) {
        if root.childNode(withName: "htIMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMVStone(on root: SCNNode) {
        if root.childNode(withName: "htIMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMVBase(on root: SCNNode) {
        if root.childNode(withName: "htIMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNumberPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
