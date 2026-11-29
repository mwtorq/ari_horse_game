import SceneKit
import UIKit

/// Soft HT SoftManureDrainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureDrainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXYBlooms(on: root)
        addGXYStems(on: root)
        addGXYLeaves(on: root)
        addGXYBees(on: root)
        addGXYDew(on: root)
        addGXYGrass(on: root)
        addGXYButterfly(on: root)
        addGXYStone(on: root)
        addGXYSoil(on: root)
        addGXYCloth(on: root)
        addGXYBase(on: root)
        addGXYShadow(on: root)
        polishSoftManureDrainBarnMossCrestMaterials(on: root)
    }

    private static func addGXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureDrainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXYStems(on root: SCNNode) {
        if root.childNode(withName: "htGXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureDrainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureDrainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXYBees(on root: SCNNode) {
        if root.childNode(withName: "htGXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureDrainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXYDew(on root: SCNNode) {
        if root.childNode(withName: "htGXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureDrainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureDrainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureDrainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXYStone(on root: SCNNode) {
        if root.childNode(withName: "htGXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureDrainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureDrainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureDrainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXYBase(on root: SCNNode) {
        if root.childNode(withName: "htGXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureDrainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softManureDrainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureDrainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
