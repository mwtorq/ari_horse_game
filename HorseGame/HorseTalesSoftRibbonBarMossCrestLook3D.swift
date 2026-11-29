import SceneKit
import UIKit

/// Soft HT SoftRibbonBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNbfBlooms(on: root)
        addNbfStems(on: root)
        addNbfLeaves(on: root)
        addNbfBees(on: root)
        addNbfDew(on: root)
        addNbfGrass(on: root)
        addNbfButterfly(on: root)
        addNbfStone(on: root)
        addNbfSoil(on: root)
        addNbfCloth(on: root)
        addNbfBase(on: root)
        addNbfShadow(on: root)
        polishSoftRibbonBarMossCrestMaterials(on: root)
    }

    private static func addNbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbfStems(on root: SCNNode) {
        if root.childNode(withName: "htNbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNbfBees(on root: SCNNode) {
        if root.childNode(withName: "htNbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbfDew(on root: SCNNode) {
        if root.childNode(withName: "htNbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htNbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbfStone(on root: SCNNode) {
        if root.childNode(withName: "htNbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htNbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htNbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbfBase(on root: SCNNode) {
        if root.childNode(withName: "htNbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htNbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
