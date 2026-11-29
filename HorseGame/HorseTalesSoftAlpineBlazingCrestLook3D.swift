import SceneKit
import UIKit

/// Soft HT SoftAlpineBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlpineBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAbcBlooms(on: root)
        addAbcStems(on: root)
        addAbcLeaves(on: root)
        addAbcBees(on: root)
        addAbcDew(on: root)
        addAbcGrass(on: root)
        addAbcButterfly(on: root)
        addAbcStone(on: root)
        addAbcSoil(on: root)
        addAbcCloth(on: root)
        addAbcBase(on: root)
        addAbcShadow(on: root)
        polishSoftAlpineBlazingCrestMaterials(on: root)
    }

    private static func addAbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlpineBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbcStems(on root: SCNNode) {
        if root.childNode(withName: "htAbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlpineBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlpineBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAbcBees(on root: SCNNode) {
        if root.childNode(withName: "htAbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlpineBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbcDew(on root: SCNNode) {
        if root.childNode(withName: "htAbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlpineBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htAbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlpineBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlpineBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbcStone(on root: SCNNode) {
        if root.childNode(withName: "htAbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlpineBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htAbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlpineBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htAbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlpineBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbcBase(on root: SCNNode) {
        if root.childNode(withName: "htAbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlpineBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htAbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAlpineBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlpineBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
