import SceneKit
import UIKit

/// Soft HT SoftLichen accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLichenLook3D {

    static func applyAll(on root: SCNNode) {
        addSlcBlooms(on: root)
        addSlcStems(on: root)
        addSlcLeaves(on: root)
        addSlcBees(on: root)
        addSlcDew(on: root)
        addSlcGrass(on: root)
        addSlcButterfly(on: root)
        addSlcStone(on: root)
        addSlcSoil(on: root)
        addSlcCloth(on: root)
        addSlcBase(on: root)
        addSlcShadow(on: root)
        polishSoftLichenMaterials(on: root)
    }

    private static func addSlcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLichenBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.06, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlcStems(on root: SCNNode) {
        if root.childNode(withName: "htSlcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLichenStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.03, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLichenLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.09, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlcBees(on root: SCNNode) {
        if root.childNode(withName: "htSlcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLichenBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.12, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlcDew(on root: SCNNode) {
        if root.childNode(withName: "htSlcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLichenDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.04, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLichenGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.08, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLichenButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.18, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlcStone(on root: SCNNode) {
        if root.childNode(withName: "htSlcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLichenStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softLichenSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSlcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softLichenCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSlcBase(on root: SCNNode) {
        if root.childNode(withName: "htSlcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softLichenBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSlcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlcShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softLichenShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftLichenMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
