import SceneKit
import UIKit

/// Soft HT SoftFruitBowlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFruitBowlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVbuBlooms(on: root)
        addVbuStems(on: root)
        addVbuLeaves(on: root)
        addVbuBees(on: root)
        addVbuDew(on: root)
        addVbuGrass(on: root)
        addVbuButterfly(on: root)
        addVbuStone(on: root)
        addVbuSoil(on: root)
        addVbuCloth(on: root)
        addVbuBase(on: root)
        addVbuShadow(on: root)
        polishSoftFruitBowlMossCrestMaterials(on: root)
    }

    private static func addVbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFruitBowlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbuStems(on root: SCNNode) {
        if root.childNode(withName: "htVbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFruitBowlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFruitBowlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVbuBees(on root: SCNNode) {
        if root.childNode(withName: "htVbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFruitBowlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbuDew(on root: SCNNode) {
        if root.childNode(withName: "htVbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFruitBowlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htVbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFruitBowlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFruitBowlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbuStone(on root: SCNNode) {
        if root.childNode(withName: "htVbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFruitBowlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htVbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFruitBowlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htVbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFruitBowlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbuBase(on root: SCNNode) {
        if root.childNode(withName: "htVbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFruitBowlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htVbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbuShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFruitBowlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFruitBowlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
