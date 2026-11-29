import SceneKit
import UIKit

/// Soft HT SoftFarrierCoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierCoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMUBlooms(on: root)
        addHMUStems(on: root)
        addHMULeaves(on: root)
        addHMUBees(on: root)
        addHMUDew(on: root)
        addHMUGrass(on: root)
        addHMUButterfly(on: root)
        addHMUStone(on: root)
        addHMUSoil(on: root)
        addHMUCloth(on: root)
        addHMUBase(on: root)
        addHMUShadow(on: root)
        polishSoftFarrierCoalMossCrestMaterials(on: root)
    }

    private static func addHMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierCoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMUStems(on root: SCNNode) {
        if root.childNode(withName: "htHMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierCoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierCoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMUBees(on root: SCNNode) {
        if root.childNode(withName: "htHMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierCoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMUDew(on root: SCNNode) {
        if root.childNode(withName: "htHMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierCoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierCoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierCoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMUStone(on root: SCNNode) {
        if root.childNode(withName: "htHMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierCoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierCoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierCoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMUBase(on root: SCNNode) {
        if root.childNode(withName: "htHMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierCoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarrierCoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierCoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
