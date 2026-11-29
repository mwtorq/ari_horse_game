import SceneKit
import UIKit

/// Soft HT SoftOBSleeveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOBSleeveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEYBlooms(on: root)
        addGEYStems(on: root)
        addGEYLeaves(on: root)
        addGEYBees(on: root)
        addGEYDew(on: root)
        addGEYGrass(on: root)
        addGEYButterfly(on: root)
        addGEYStone(on: root)
        addGEYSoil(on: root)
        addGEYCloth(on: root)
        addGEYBase(on: root)
        addGEYShadow(on: root)
        polishSoftOBSleeveBarnMossCrestMaterials(on: root)
    }

    private static func addGEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOBSleeveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEYStems(on root: SCNNode) {
        if root.childNode(withName: "htGEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOBSleeveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOBSleeveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEYBees(on root: SCNNode) {
        if root.childNode(withName: "htGEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOBSleeveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEYDew(on root: SCNNode) {
        if root.childNode(withName: "htGEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOBSleeveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOBSleeveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOBSleeveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEYStone(on root: SCNNode) {
        if root.childNode(withName: "htGEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOBSleeveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOBSleeveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOBSleeveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEYBase(on root: SCNNode) {
        if root.childNode(withName: "htGEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOBSleeveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOBSleeveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOBSleeveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
