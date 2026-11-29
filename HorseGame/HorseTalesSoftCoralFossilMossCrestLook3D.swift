import SceneKit
import UIKit

/// Soft HT SoftCoralFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoralFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNeiBlooms(on: root)
        addNeiStems(on: root)
        addNeiLeaves(on: root)
        addNeiBees(on: root)
        addNeiDew(on: root)
        addNeiGrass(on: root)
        addNeiButterfly(on: root)
        addNeiStone(on: root)
        addNeiSoil(on: root)
        addNeiCloth(on: root)
        addNeiBase(on: root)
        addNeiShadow(on: root)
        polishSoftCoralFossilMossCrestMaterials(on: root)
    }

    private static func addNeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoralFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNeiStems(on root: SCNNode) {
        if root.childNode(withName: "htNeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoralFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoralFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNeiBees(on root: SCNNode) {
        if root.childNode(withName: "htNeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoralFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNeiDew(on root: SCNNode) {
        if root.childNode(withName: "htNeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoralFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htNeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoralFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoralFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNeiStone(on root: SCNNode) {
        if root.childNode(withName: "htNeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoralFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htNeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoralFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htNeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoralFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNeiBase(on root: SCNNode) {
        if root.childNode(withName: "htNeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoralFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htNeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNeiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoralFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoralFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
