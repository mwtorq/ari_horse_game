import SceneKit
import UIKit

/// Soft HT SoftNutBowlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNutBowlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWUBlooms(on: root)
        addDWUStems(on: root)
        addDWULeaves(on: root)
        addDWUBees(on: root)
        addDWUDew(on: root)
        addDWUGrass(on: root)
        addDWUButterfly(on: root)
        addDWUStone(on: root)
        addDWUSoil(on: root)
        addDWUCloth(on: root)
        addDWUBase(on: root)
        addDWUShadow(on: root)
        polishSoftNutBowlMossCrestMaterials(on: root)
    }

    private static func addDWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNutBowlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWUStems(on root: SCNNode) {
        if root.childNode(withName: "htDWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNutBowlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNutBowlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWUBees(on root: SCNNode) {
        if root.childNode(withName: "htDWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNutBowlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWUDew(on root: SCNNode) {
        if root.childNode(withName: "htDWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNutBowlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNutBowlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNutBowlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWUStone(on root: SCNNode) {
        if root.childNode(withName: "htDWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNutBowlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNutBowlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNutBowlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWUBase(on root: SCNNode) {
        if root.childNode(withName: "htDWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNutBowlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNutBowlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNutBowlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
