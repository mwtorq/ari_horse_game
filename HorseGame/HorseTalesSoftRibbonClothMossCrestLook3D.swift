import SceneKit
import UIKit

/// Soft HT SoftRibbonClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINZBlooms(on: root)
        addINZStems(on: root)
        addINZLeaves(on: root)
        addINZBees(on: root)
        addINZDew(on: root)
        addINZGrass(on: root)
        addINZButterfly(on: root)
        addINZStone(on: root)
        addINZSoil(on: root)
        addINZCloth(on: root)
        addINZBase(on: root)
        addINZShadow(on: root)
        polishSoftRibbonClothMossCrestMaterials(on: root)
    }

    private static func addINZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINZStems(on root: SCNNode) {
        if root.childNode(withName: "htINZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINZBees(on root: SCNNode) {
        if root.childNode(withName: "htINZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINZDew(on root: SCNNode) {
        if root.childNode(withName: "htINZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINZGrass(on root: SCNNode) {
        if root.childNode(withName: "htINZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINZStone(on root: SCNNode) {
        if root.childNode(withName: "htINZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINZSoil(on root: SCNNode) {
        if root.childNode(withName: "htINZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINZCloth(on root: SCNNode) {
        if root.childNode(withName: "htINZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINZBase(on root: SCNNode) {
        if root.childNode(withName: "htINZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINZShadow(on root: SCNNode) {
        if root.childNode(withName: "htINZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
