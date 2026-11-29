import SceneKit
import UIKit

/// Soft HT SoftForcepsBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForcepsBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDOBlooms(on: root)
        addGDOStems(on: root)
        addGDOLeaves(on: root)
        addGDOBees(on: root)
        addGDODew(on: root)
        addGDOGrass(on: root)
        addGDOButterfly(on: root)
        addGDOStone(on: root)
        addGDOSoil(on: root)
        addGDOCloth(on: root)
        addGDOBase(on: root)
        addGDOShadow(on: root)
        polishSoftForcepsBarnMossCrestMaterials(on: root)
    }

    private static func addGDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softForcepsBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDOStems(on root: SCNNode) {
        if root.childNode(withName: "htGDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softForcepsBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softForcepsBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDOBees(on root: SCNNode) {
        if root.childNode(withName: "htGDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softForcepsBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDODew(on root: SCNNode) {
        if root.childNode(withName: "htGDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softForcepsBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softForcepsBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softForcepsBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDOStone(on root: SCNNode) {
        if root.childNode(withName: "htGDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softForcepsBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForcepsBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForcepsBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDOBase(on root: SCNNode) {
        if root.childNode(withName: "htGDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForcepsBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softForcepsBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForcepsBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
