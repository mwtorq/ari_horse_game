import SceneKit
import UIKit

/// Soft HT SoftBitSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZYBlooms(on: root)
        addHZYStems(on: root)
        addHZYLeaves(on: root)
        addHZYBees(on: root)
        addHZYDew(on: root)
        addHZYGrass(on: root)
        addHZYButterfly(on: root)
        addHZYStone(on: root)
        addHZYSoil(on: root)
        addHZYCloth(on: root)
        addHZYBase(on: root)
        addHZYShadow(on: root)
        polishSoftBitSignBarnMossCrestMaterials(on: root)
    }

    private static func addHZYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZYStems(on root: SCNNode) {
        if root.childNode(withName: "htHZYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZYBees(on root: SCNNode) {
        if root.childNode(withName: "htHZYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZYDew(on root: SCNNode) {
        if root.childNode(withName: "htHZYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZYStone(on root: SCNNode) {
        if root.childNode(withName: "htHZYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZYBase(on root: SCNNode) {
        if root.childNode(withName: "htHZYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
