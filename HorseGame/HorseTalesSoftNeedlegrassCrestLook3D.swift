import SceneKit
import UIKit

/// Soft HT SoftNeedlegrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedlegrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNdgBlooms(on: root)
        addNdgStems(on: root)
        addNdgLeaves(on: root)
        addNdgBees(on: root)
        addNdgDew(on: root)
        addNdgGrass(on: root)
        addNdgButterfly(on: root)
        addNdgStone(on: root)
        addNdgSoil(on: root)
        addNdgCloth(on: root)
        addNdgBase(on: root)
        addNdgShadow(on: root)
        polishSoftNeedlegrassCrestMaterials(on: root)
    }

    private static func addNdgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNdgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedlegrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNdgStems(on root: SCNNode) {
        if root.childNode(withName: "htNdgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedlegrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNdgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNdgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedlegrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNdgBees(on root: SCNNode) {
        if root.childNode(withName: "htNdgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedlegrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNdgDew(on root: SCNNode) {
        if root.childNode(withName: "htNdgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedlegrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNdgGrass(on root: SCNNode) {
        if root.childNode(withName: "htNdgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedlegrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNdgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNdgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedlegrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNdgStone(on root: SCNNode) {
        if root.childNode(withName: "htNdgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedlegrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNdgSoil(on root: SCNNode) {
        if root.childNode(withName: "htNdgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedlegrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNdgCloth(on root: SCNNode) {
        if root.childNode(withName: "htNdgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedlegrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNdgBase(on root: SCNNode) {
        if root.childNode(withName: "htNdgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedlegrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNdgShadow(on root: SCNNode) {
        if root.childNode(withName: "htNdgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNdgShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedlegrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedlegrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
