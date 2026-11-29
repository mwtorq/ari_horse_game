import SceneKit
import UIKit

/// Soft HT SoftRibbonRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINPBlooms(on: root)
        addINPStems(on: root)
        addINPLeaves(on: root)
        addINPBees(on: root)
        addINPDew(on: root)
        addINPGrass(on: root)
        addINPButterfly(on: root)
        addINPStone(on: root)
        addINPSoil(on: root)
        addINPCloth(on: root)
        addINPBase(on: root)
        addINPShadow(on: root)
        polishSoftRibbonRedBarnMossCrestMaterials(on: root)
    }

    private static func addINPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINPStems(on root: SCNNode) {
        if root.childNode(withName: "htINPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINPBees(on root: SCNNode) {
        if root.childNode(withName: "htINPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINPDew(on root: SCNNode) {
        if root.childNode(withName: "htINPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINPGrass(on root: SCNNode) {
        if root.childNode(withName: "htINPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINPStone(on root: SCNNode) {
        if root.childNode(withName: "htINPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINPSoil(on root: SCNNode) {
        if root.childNode(withName: "htINPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINPCloth(on root: SCNNode) {
        if root.childNode(withName: "htINPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINPBase(on root: SCNNode) {
        if root.childNode(withName: "htINPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINPShadow(on root: SCNNode) {
        if root.childNode(withName: "htINPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
