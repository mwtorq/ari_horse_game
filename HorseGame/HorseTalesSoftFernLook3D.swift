import SceneKit
import UIKit

/// Soft HT SoftFern accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFernLook3D {

    static func applyAll(on root: SCNNode) {
        addSfrBlooms(on: root)
        addSfrStems(on: root)
        addSfrLeaves(on: root)
        addSfrBees(on: root)
        addSfrDew(on: root)
        addSfrGrass(on: root)
        addSfrButterfly(on: root)
        addSfrStone(on: root)
        addSfrSoil(on: root)
        addSfrCloth(on: root)
        addSfrBase(on: root)
        addSfrShadow(on: root)
        polishSoftFernMaterials(on: root)
    }

    private static func addSfrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFernBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.14, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfrStems(on root: SCNNode) {
        if root.childNode(withName: "htSfrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFernStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.07, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFernLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.17, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfrBees(on root: SCNNode) {
        if root.childNode(withName: "htSfrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFernBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.24, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfrDew(on root: SCNNode) {
        if root.childNode(withName: "htSfrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFernDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.08, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfrGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFernGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.16, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFernButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.3, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfrStone(on root: SCNNode) {
        if root.childNode(withName: "htSfrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFernStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfrSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softFernSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSfrCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softFernCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSfrBase(on root: SCNNode) {
        if root.childNode(withName: "htSfrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softFernBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSfrShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfrShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softFernShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftFernMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
