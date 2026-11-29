import SceneKit
import UIKit

/// Soft HT SoftMedalBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQIBlooms(on: root)
        addIQIStems(on: root)
        addIQILeaves(on: root)
        addIQIBees(on: root)
        addIQIDew(on: root)
        addIQIGrass(on: root)
        addIQIButterfly(on: root)
        addIQIStone(on: root)
        addIQISoil(on: root)
        addIQICloth(on: root)
        addIQIBase(on: root)
        addIQIShadow(on: root)
        polishSoftMedalBrushMossCrestMaterials(on: root)
    }

    private static func addIQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQIStems(on root: SCNNode) {
        if root.childNode(withName: "htIQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQIBees(on root: SCNNode) {
        if root.childNode(withName: "htIQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQIDew(on root: SCNNode) {
        if root.childNode(withName: "htIQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQIStone(on root: SCNNode) {
        if root.childNode(withName: "htIQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQISoil(on root: SCNNode) {
        if root.childNode(withName: "htIQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQICloth(on root: SCNNode) {
        if root.childNode(withName: "htIQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQIBase(on root: SCNNode) {
        if root.childNode(withName: "htIQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMedalBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
