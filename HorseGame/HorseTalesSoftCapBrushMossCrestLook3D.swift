import SceneKit
import UIKit

/// Soft HT SoftCapBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWIBlooms(on: root)
        addJWIStems(on: root)
        addJWILeaves(on: root)
        addJWIBees(on: root)
        addJWIDew(on: root)
        addJWIGrass(on: root)
        addJWIButterfly(on: root)
        addJWIStone(on: root)
        addJWISoil(on: root)
        addJWICloth(on: root)
        addJWIBase(on: root)
        addJWIShadow(on: root)
        polishSoftCapBrushMossCrestMaterials(on: root)
    }

    private static func addJWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWIStems(on root: SCNNode) {
        if root.childNode(withName: "htJWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWIBees(on root: SCNNode) {
        if root.childNode(withName: "htJWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWIDew(on root: SCNNode) {
        if root.childNode(withName: "htJWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWIStone(on root: SCNNode) {
        if root.childNode(withName: "htJWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWISoil(on root: SCNNode) {
        if root.childNode(withName: "htJWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWICloth(on root: SCNNode) {
        if root.childNode(withName: "htJWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWIBase(on root: SCNNode) {
        if root.childNode(withName: "htJWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCapBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
