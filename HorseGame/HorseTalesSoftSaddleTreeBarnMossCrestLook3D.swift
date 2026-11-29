import SceneKit
import UIKit

/// Soft HT SoftSaddleTreeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleTreeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOYBlooms(on: root)
        addHOYStems(on: root)
        addHOYLeaves(on: root)
        addHOYBees(on: root)
        addHOYDew(on: root)
        addHOYGrass(on: root)
        addHOYButterfly(on: root)
        addHOYStone(on: root)
        addHOYSoil(on: root)
        addHOYCloth(on: root)
        addHOYBase(on: root)
        addHOYShadow(on: root)
        polishSoftSaddleTreeBarnMossCrestMaterials(on: root)
    }

    private static func addHOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleTreeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOYStems(on root: SCNNode) {
        if root.childNode(withName: "htHOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleTreeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleTreeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOYBees(on root: SCNNode) {
        if root.childNode(withName: "htHOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleTreeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOYDew(on root: SCNNode) {
        if root.childNode(withName: "htHOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleTreeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleTreeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleTreeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOYStone(on root: SCNNode) {
        if root.childNode(withName: "htHOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleTreeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleTreeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleTreeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOYBase(on root: SCNNode) {
        if root.childNode(withName: "htHOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleTreeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleTreeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleTreeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
