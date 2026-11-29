import SceneKit
import UIKit

/// Soft HT SoftSandwichTinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandwichTinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUbuBlooms(on: root)
        addUbuStems(on: root)
        addUbuLeaves(on: root)
        addUbuBees(on: root)
        addUbuDew(on: root)
        addUbuGrass(on: root)
        addUbuButterfly(on: root)
        addUbuStone(on: root)
        addUbuSoil(on: root)
        addUbuCloth(on: root)
        addUbuBase(on: root)
        addUbuShadow(on: root)
        polishSoftSandwichTinMossCrestMaterials(on: root)
    }

    private static func addUbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandwichTinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbuStems(on root: SCNNode) {
        if root.childNode(withName: "htUbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandwichTinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandwichTinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUbuBees(on root: SCNNode) {
        if root.childNode(withName: "htUbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandwichTinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbuDew(on root: SCNNode) {
        if root.childNode(withName: "htUbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandwichTinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htUbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandwichTinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandwichTinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbuStone(on root: SCNNode) {
        if root.childNode(withName: "htUbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandwichTinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htUbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandwichTinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htUbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandwichTinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbuBase(on root: SCNNode) {
        if root.childNode(withName: "htUbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandwichTinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htUbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandwichTinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandwichTinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
