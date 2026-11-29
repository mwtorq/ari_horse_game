import SceneKit
import UIKit

/// Soft HT Switchgrass accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSwitchgrassLook3D {

    static func applyAll(on root: SCNNode) {
        addSwgBlooms(on: root)
        addSwgStems(on: root)
        addSwgLeaves(on: root)
        addSwgBees(on: root)
        addSwgDew(on: root)
        addSwgGrass(on: root)
        addSwgButterfly(on: root)
        addSwgStone(on: root)
        addSwgSoil(on: root)
        addSwgCloth(on: root)
        addSwgBase(on: root)
        addSwgShadow(on: root)
        polishSwitchgrassMaterials(on: root)
    }

    private static func addSwgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.switchgrassBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.28, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwgStems(on root: SCNNode) {
        if root.childNode(withName: "htSwgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.switchgrassStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.14, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.switchgrassLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.31, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwgBees(on root: SCNNode) {
        if root.childNode(withName: "htSwgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.switchgrassBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.38, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwgDew(on root: SCNNode) {
        if root.childNode(withName: "htSwgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.switchgrassDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.15, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwgGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.switchgrassGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.3, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.switchgrassButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.44, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwgStone(on root: SCNNode) {
        if root.childNode(withName: "htSwgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.switchgrassStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwgSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.switchgrassSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSwgCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.switchgrassCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSwgBase(on root: SCNNode) {
        if root.childNode(withName: "htSwgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.switchgrassBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSwgShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwgShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.switchgrassShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSwitchgrassMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
