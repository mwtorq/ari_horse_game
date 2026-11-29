import SceneKit
import UIKit

/// Soft HT SoftEdgeBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJVBlooms(on: root)
        addKJVStems(on: root)
        addKJVLeaves(on: root)
        addKJVBees(on: root)
        addKJVDew(on: root)
        addKJVGrass(on: root)
        addKJVButterfly(on: root)
        addKJVStone(on: root)
        addKJVSoil(on: root)
        addKJVCloth(on: root)
        addKJVBase(on: root)
        addKJVShadow(on: root)
        polishSoftEdgeBagBarnMossCrestMaterials(on: root)
    }

    private static func addKJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJVStems(on root: SCNNode) {
        if root.childNode(withName: "htKJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJVBees(on root: SCNNode) {
        if root.childNode(withName: "htKJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJVDew(on root: SCNNode) {
        if root.childNode(withName: "htKJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJVStone(on root: SCNNode) {
        if root.childNode(withName: "htKJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJVBase(on root: SCNNode) {
        if root.childNode(withName: "htKJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgeBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
