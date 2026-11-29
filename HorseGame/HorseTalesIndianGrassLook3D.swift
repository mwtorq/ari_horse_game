import SceneKit
import UIKit

/// Soft HT IndianGrass accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIndianGrassLook3D {

    static func applyAll(on root: SCNNode) {
        addIgrBlooms(on: root)
        addIgrStems(on: root)
        addIgrLeaves(on: root)
        addIgrBees(on: root)
        addIgrDew(on: root)
        addIgrGrass(on: root)
        addIgrButterfly(on: root)
        addIgrStone(on: root)
        addIgrSoil(on: root)
        addIgrCloth(on: root)
        addIgrBase(on: root)
        addIgrShadow(on: root)
        polishIndianGrassMaterials(on: root)
    }

    private static func addIgrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIgrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.indianGrassBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.32, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgrStems(on root: SCNNode) {
        if root.childNode(withName: "htIgrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.indianGrassStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.16, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIgrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIgrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.indianGrassLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.35, p.z + 0.35)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIgrBees(on root: SCNNode) {
        if root.childNode(withName: "htIgrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.indianGrassBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.42, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgrDew(on root: SCNNode) {
        if root.childNode(withName: "htIgrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.indianGrassDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.17, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIgrGrass(on root: SCNNode) {
        if root.childNode(withName: "htIgrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.indianGrassGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.34, p.z + 0.3)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIgrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIgrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.indianGrassButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.48, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIgrStone(on root: SCNNode) {
        if root.childNode(withName: "htIgrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.indianGrassStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIgrSoil(on root: SCNNode) {
        if root.childNode(withName: "htIgrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.indianGrassSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addIgrCloth(on root: SCNNode) {
        if root.childNode(withName: "htIgrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.indianGrassCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addIgrBase(on root: SCNNode) {
        if root.childNode(withName: "htIgrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.indianGrassBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addIgrShadow(on root: SCNNode) {
        if root.childNode(withName: "htIgrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIgrShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.indianGrassShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishIndianGrassMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
