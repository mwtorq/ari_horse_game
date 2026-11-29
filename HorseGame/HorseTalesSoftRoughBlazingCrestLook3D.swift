import SceneKit
import UIKit

/// Soft HT SoftRoughBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoughBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRbcBlooms(on: root)
        addRbcStems(on: root)
        addRbcLeaves(on: root)
        addRbcBees(on: root)
        addRbcDew(on: root)
        addRbcGrass(on: root)
        addRbcButterfly(on: root)
        addRbcStone(on: root)
        addRbcSoil(on: root)
        addRbcCloth(on: root)
        addRbcBase(on: root)
        addRbcShadow(on: root)
        polishSoftRoughBlazingCrestMaterials(on: root)
    }

    private static func addRbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoughBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbcStems(on root: SCNNode) {
        if root.childNode(withName: "htRbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoughBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoughBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRbcBees(on root: SCNNode) {
        if root.childNode(withName: "htRbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoughBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbcDew(on root: SCNNode) {
        if root.childNode(withName: "htRbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoughBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htRbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoughBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoughBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbcStone(on root: SCNNode) {
        if root.childNode(withName: "htRbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoughBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htRbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoughBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htRbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoughBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbcBase(on root: SCNNode) {
        if root.childNode(withName: "htRbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoughBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htRbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoughBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoughBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
