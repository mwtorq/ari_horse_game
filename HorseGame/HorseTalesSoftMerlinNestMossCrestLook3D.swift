import SceneKit
import UIKit

/// Soft HT SoftMerlinNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMerlinNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJYBlooms(on: root)
        addBJYStems(on: root)
        addBJYLeaves(on: root)
        addBJYBees(on: root)
        addBJYDew(on: root)
        addBJYGrass(on: root)
        addBJYButterfly(on: root)
        addBJYStone(on: root)
        addBJYSoil(on: root)
        addBJYCloth(on: root)
        addBJYBase(on: root)
        addBJYShadow(on: root)
        polishSoftMerlinNestMossCrestMaterials(on: root)
    }

    private static func addBJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMerlinNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJYStems(on root: SCNNode) {
        if root.childNode(withName: "htBJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMerlinNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMerlinNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJYBees(on root: SCNNode) {
        if root.childNode(withName: "htBJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMerlinNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJYDew(on root: SCNNode) {
        if root.childNode(withName: "htBJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMerlinNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMerlinNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMerlinNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJYStone(on root: SCNNode) {
        if root.childNode(withName: "htBJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMerlinNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMerlinNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMerlinNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJYBase(on root: SCNNode) {
        if root.childNode(withName: "htBJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMerlinNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMerlinNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMerlinNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
