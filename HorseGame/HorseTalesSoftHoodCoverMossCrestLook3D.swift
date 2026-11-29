import SceneKit
import UIKit

/// Soft HT SoftHoodCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoodCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTVBlooms(on: root)
        addBTVStems(on: root)
        addBTVLeaves(on: root)
        addBTVBees(on: root)
        addBTVDew(on: root)
        addBTVGrass(on: root)
        addBTVButterfly(on: root)
        addBTVStone(on: root)
        addBTVSoil(on: root)
        addBTVCloth(on: root)
        addBTVBase(on: root)
        addBTVShadow(on: root)
        polishSoftHoodCoverMossCrestMaterials(on: root)
    }

    private static func addBTVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoodCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTVStems(on root: SCNNode) {
        if root.childNode(withName: "htBTVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoodCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoodCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTVBees(on root: SCNNode) {
        if root.childNode(withName: "htBTVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoodCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTVDew(on root: SCNNode) {
        if root.childNode(withName: "htBTVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoodCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoodCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoodCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTVStone(on root: SCNNode) {
        if root.childNode(withName: "htBTVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoodCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoodCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoodCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTVBase(on root: SCNNode) {
        if root.childNode(withName: "htBTVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoodCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoodCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoodCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
