import SceneKit
import UIKit

/// Soft HT SoftSnakeJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnakeJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNYBlooms(on: root)
        addFNYStems(on: root)
        addFNYLeaves(on: root)
        addFNYBees(on: root)
        addFNYDew(on: root)
        addFNYGrass(on: root)
        addFNYButterfly(on: root)
        addFNYStone(on: root)
        addFNYSoil(on: root)
        addFNYCloth(on: root)
        addFNYBase(on: root)
        addFNYShadow(on: root)
        polishSoftSnakeJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnakeJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNYStems(on root: SCNNode) {
        if root.childNode(withName: "htFNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnakeJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnakeJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNYBees(on root: SCNNode) {
        if root.childNode(withName: "htFNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnakeJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNYDew(on root: SCNNode) {
        if root.childNode(withName: "htFNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnakeJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnakeJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnakeJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNYStone(on root: SCNNode) {
        if root.childNode(withName: "htFNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnakeJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnakeJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnakeJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNYBase(on root: SCNNode) {
        if root.childNode(withName: "htFNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnakeJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnakeJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnakeJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
