import SceneKit
import UIKit

/// Soft HT SoftCoreBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXOBlooms(on: root)
        addJXOStems(on: root)
        addJXOLeaves(on: root)
        addJXOBees(on: root)
        addJXODew(on: root)
        addJXOGrass(on: root)
        addJXOButterfly(on: root)
        addJXOStone(on: root)
        addJXOSoil(on: root)
        addJXOCloth(on: root)
        addJXOBase(on: root)
        addJXOShadow(on: root)
        polishSoftCoreBrushMossCrestMaterials(on: root)
    }

    private static func addJXOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXOStems(on root: SCNNode) {
        if root.childNode(withName: "htJXOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXOBees(on root: SCNNode) {
        if root.childNode(withName: "htJXOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXODew(on root: SCNNode) {
        if root.childNode(withName: "htJXODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXOStone(on root: SCNNode) {
        if root.childNode(withName: "htJXOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXOBase(on root: SCNNode) {
        if root.childNode(withName: "htJXOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
