import SceneKit
import UIKit

/// Soft HT SoftFlareNutWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlareNutWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWIBlooms(on: root)
        addCWIStems(on: root)
        addCWILeaves(on: root)
        addCWIBees(on: root)
        addCWIDew(on: root)
        addCWIGrass(on: root)
        addCWIButterfly(on: root)
        addCWIStone(on: root)
        addCWISoil(on: root)
        addCWICloth(on: root)
        addCWIBase(on: root)
        addCWIShadow(on: root)
        polishSoftFlareNutWrenchMossCrestMaterials(on: root)
    }

    private static func addCWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlareNutWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWIStems(on root: SCNNode) {
        if root.childNode(withName: "htCWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlareNutWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlareNutWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWIBees(on root: SCNNode) {
        if root.childNode(withName: "htCWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlareNutWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWIDew(on root: SCNNode) {
        if root.childNode(withName: "htCWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlareNutWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlareNutWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlareNutWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWIStone(on root: SCNNode) {
        if root.childNode(withName: "htCWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlareNutWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWISoil(on root: SCNNode) {
        if root.childNode(withName: "htCWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlareNutWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWICloth(on root: SCNNode) {
        if root.childNode(withName: "htCWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlareNutWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWIBase(on root: SCNNode) {
        if root.childNode(withName: "htCWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlareNutWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlareNutWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlareNutWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
