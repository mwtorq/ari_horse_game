import SceneKit
import UIKit

/// Soft HT SoftMicStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMicStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIUBlooms(on: root)
        addGIUStems(on: root)
        addGIULeaves(on: root)
        addGIUBees(on: root)
        addGIUDew(on: root)
        addGIUGrass(on: root)
        addGIUButterfly(on: root)
        addGIUStone(on: root)
        addGIUSoil(on: root)
        addGIUCloth(on: root)
        addGIUBase(on: root)
        addGIUShadow(on: root)
        polishSoftMicStandBarnMossCrestMaterials(on: root)
    }

    private static func addGIUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMicStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIUStems(on root: SCNNode) {
        if root.childNode(withName: "htGIUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMicStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMicStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIUBees(on root: SCNNode) {
        if root.childNode(withName: "htGIUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMicStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIUDew(on root: SCNNode) {
        if root.childNode(withName: "htGIUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMicStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMicStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMicStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIUStone(on root: SCNNode) {
        if root.childNode(withName: "htGIUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMicStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIUBase(on root: SCNNode) {
        if root.childNode(withName: "htGIUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMicStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMicStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
