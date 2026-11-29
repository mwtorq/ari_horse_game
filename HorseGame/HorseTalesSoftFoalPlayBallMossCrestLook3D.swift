import SceneKit
import UIKit

/// Soft HT SoftFoalPlayBallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalPlayBallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCYBlooms(on: root)
        addGCYStems(on: root)
        addGCYLeaves(on: root)
        addGCYBees(on: root)
        addGCYDew(on: root)
        addGCYGrass(on: root)
        addGCYButterfly(on: root)
        addGCYStone(on: root)
        addGCYSoil(on: root)
        addGCYCloth(on: root)
        addGCYBase(on: root)
        addGCYShadow(on: root)
        polishSoftFoalPlayBallMossCrestMaterials(on: root)
    }

    private static func addGCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalPlayBallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCYStems(on root: SCNNode) {
        if root.childNode(withName: "htGCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalPlayBallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalPlayBallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCYBees(on root: SCNNode) {
        if root.childNode(withName: "htGCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalPlayBallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCYDew(on root: SCNNode) {
        if root.childNode(withName: "htGCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalPlayBallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalPlayBallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalPlayBallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCYStone(on root: SCNNode) {
        if root.childNode(withName: "htGCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalPlayBallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFoalPlayBallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFoalPlayBallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCYBase(on root: SCNNode) {
        if root.childNode(withName: "htGCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFoalPlayBallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFoalPlayBallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalPlayBallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
