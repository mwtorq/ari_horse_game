import SceneKit
import UIKit

/// Soft HT SoftBadgeDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMZBlooms(on: root)
        addJMZStems(on: root)
        addJMZLeaves(on: root)
        addJMZBees(on: root)
        addJMZDew(on: root)
        addJMZGrass(on: root)
        addJMZButterfly(on: root)
        addJMZStone(on: root)
        addJMZSoil(on: root)
        addJMZCloth(on: root)
        addJMZBase(on: root)
        addJMZShadow(on: root)
        polishSoftBadgeDryBarnMossCrestMaterials(on: root)
    }

    private static func addJMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMZStems(on root: SCNNode) {
        if root.childNode(withName: "htJMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMZBees(on root: SCNNode) {
        if root.childNode(withName: "htJMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMZDew(on root: SCNNode) {
        if root.childNode(withName: "htJMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMZStone(on root: SCNNode) {
        if root.childNode(withName: "htJMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMZBase(on root: SCNNode) {
        if root.childNode(withName: "htJMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
