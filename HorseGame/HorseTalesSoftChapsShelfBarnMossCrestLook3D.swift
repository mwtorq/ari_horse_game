import SceneKit
import UIKit

/// Soft HT SoftChapsShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGYBlooms(on: root)
        addIGYStems(on: root)
        addIGYLeaves(on: root)
        addIGYBees(on: root)
        addIGYDew(on: root)
        addIGYGrass(on: root)
        addIGYButterfly(on: root)
        addIGYStone(on: root)
        addIGYSoil(on: root)
        addIGYCloth(on: root)
        addIGYBase(on: root)
        addIGYShadow(on: root)
        polishSoftChapsShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGYStems(on root: SCNNode) {
        if root.childNode(withName: "htIGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGYBees(on root: SCNNode) {
        if root.childNode(withName: "htIGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGYDew(on root: SCNNode) {
        if root.childNode(withName: "htIGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGYStone(on root: SCNNode) {
        if root.childNode(withName: "htIGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGYBase(on root: SCNNode) {
        if root.childNode(withName: "htIGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChapsShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
