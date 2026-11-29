import SceneKit
import UIKit

/// Soft HT SoftKabocha accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKabochaLook3D {

    static func applyAll(on root: SCNNode) {{

        addKbcBlooms(on: root)
        addKbcStems(on: root)
        addKbcLeaves(on: root)
        addKbcBees(on: root)
        addKbcDew(on: root)
        addKbcGrass(on: root)
        addKbcButterfly(on: root)
        addKbcStone(on: root)
        addKbcSoil(on: root)
        addKbcCloth(on: root)
        addKbcBase(on: root)
        addKbcShadow(on: root)
        polishSoftKabochaMaterials(on: root)
    }

    private static func addKbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKabochaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbcStems(on root: SCNNode) {
        if root.childNode(withName: "htKbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKabochaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKabochaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKbcBees(on root: SCNNode) {
        if root.childNode(withName: "htKbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKabochaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbcDew(on root: SCNNode) {
        if root.childNode(withName: "htKbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKabochaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htKbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKabochaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKabochaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbcStone(on root: SCNNode) {
        if root.childNode(withName: "htKbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKabochaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htKbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKabochaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htKbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKabochaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbcBase(on root: SCNNode) {
        if root.childNode(withName: "htKbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKabochaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htKbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKabochaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKabochaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
