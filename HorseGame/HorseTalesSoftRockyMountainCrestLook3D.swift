import SceneKit
import UIKit

/// Soft HT SoftRockyMountainCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockyMountainCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRmcBlooms(on: root)
        addRmcStems(on: root)
        addRmcLeaves(on: root)
        addRmcBees(on: root)
        addRmcDew(on: root)
        addRmcGrass(on: root)
        addRmcButterfly(on: root)
        addRmcStone(on: root)
        addRmcSoil(on: root)
        addRmcCloth(on: root)
        addRmcBase(on: root)
        addRmcShadow(on: root)
        polishSoftRockyMountainCrestMaterials(on: root)
    }

    private static func addRmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockyMountainCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmcStems(on root: SCNNode) {
        if root.childNode(withName: "htRmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockyMountainCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockyMountainCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRmcBees(on root: SCNNode) {
        if root.childNode(withName: "htRmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockyMountainCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmcDew(on root: SCNNode) {
        if root.childNode(withName: "htRmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockyMountainCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htRmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockyMountainCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockyMountainCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRmcStone(on root: SCNNode) {
        if root.childNode(withName: "htRmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockyMountainCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htRmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRockyMountainCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htRmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRockyMountainCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmcBase(on root: SCNNode) {
        if root.childNode(withName: "htRmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRockyMountainCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htRmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRmcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRockyMountainCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockyMountainCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
