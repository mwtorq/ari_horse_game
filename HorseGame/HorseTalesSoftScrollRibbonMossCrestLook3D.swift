import SceneKit
import UIKit

/// Soft HT SoftScrollRibbonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollRibbonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJLBlooms(on: root)
        addJJLStems(on: root)
        addJJLLeaves(on: root)
        addJJLBees(on: root)
        addJJLDew(on: root)
        addJJLGrass(on: root)
        addJJLButterfly(on: root)
        addJJLStone(on: root)
        addJJLSoil(on: root)
        addJJLCloth(on: root)
        addJJLBase(on: root)
        addJJLShadow(on: root)
        polishSoftScrollRibbonMossCrestMaterials(on: root)
    }

    private static func addJJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollRibbonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJLStems(on root: SCNNode) {
        if root.childNode(withName: "htJJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollRibbonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollRibbonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJLBees(on root: SCNNode) {
        if root.childNode(withName: "htJJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollRibbonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJLDew(on root: SCNNode) {
        if root.childNode(withName: "htJJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollRibbonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollRibbonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollRibbonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJLStone(on root: SCNNode) {
        if root.childNode(withName: "htJJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollRibbonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollRibbonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollRibbonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJLBase(on root: SCNNode) {
        if root.childNode(withName: "htJJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollRibbonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrollRibbonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollRibbonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
