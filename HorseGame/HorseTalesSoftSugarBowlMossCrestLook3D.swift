import SceneKit
import UIKit

/// Soft HT SoftSugarBowlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarBowlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDbuBlooms(on: root)
        addDbuStems(on: root)
        addDbuLeaves(on: root)
        addDbuBees(on: root)
        addDbuDew(on: root)
        addDbuGrass(on: root)
        addDbuButterfly(on: root)
        addDbuStone(on: root)
        addDbuSoil(on: root)
        addDbuCloth(on: root)
        addDbuBase(on: root)
        addDbuShadow(on: root)
        polishSoftSugarBowlMossCrestMaterials(on: root)
    }

    private static func addDbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarBowlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbuStems(on root: SCNNode) {
        if root.childNode(withName: "htDbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarBowlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarBowlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbuBees(on root: SCNNode) {
        if root.childNode(withName: "htDbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarBowlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbuDew(on root: SCNNode) {
        if root.childNode(withName: "htDbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarBowlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarBowlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarBowlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbuStone(on root: SCNNode) {
        if root.childNode(withName: "htDbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarBowlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarBowlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarBowlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbuBase(on root: SCNNode) {
        if root.childNode(withName: "htDbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarBowlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbuShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarBowlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarBowlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
