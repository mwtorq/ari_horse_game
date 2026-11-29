import SceneKit
import UIKit

/// Soft HT SoftInkSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKZBlooms(on: root)
        addJKZStems(on: root)
        addJKZLeaves(on: root)
        addJKZBees(on: root)
        addJKZDew(on: root)
        addJKZGrass(on: root)
        addJKZButterfly(on: root)
        addJKZStone(on: root)
        addJKZSoil(on: root)
        addJKZCloth(on: root)
        addJKZBase(on: root)
        addJKZShadow(on: root)
        polishSoftInkSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKZStems(on root: SCNNode) {
        if root.childNode(withName: "htJKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKZBees(on root: SCNNode) {
        if root.childNode(withName: "htJKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKZDew(on root: SCNNode) {
        if root.childNode(withName: "htJKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKZStone(on root: SCNNode) {
        if root.childNode(withName: "htJKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKZBase(on root: SCNNode) {
        if root.childNode(withName: "htJKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
