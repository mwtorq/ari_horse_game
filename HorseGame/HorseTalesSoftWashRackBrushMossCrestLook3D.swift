import SceneKit
import UIKit

/// Soft HT SoftWashRackBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFXBlooms(on: root)
        addHFXStems(on: root)
        addHFXLeaves(on: root)
        addHFXBees(on: root)
        addHFXDew(on: root)
        addHFXGrass(on: root)
        addHFXButterfly(on: root)
        addHFXStone(on: root)
        addHFXSoil(on: root)
        addHFXCloth(on: root)
        addHFXBase(on: root)
        addHFXShadow(on: root)
        polishSoftWashRackBrushMossCrestMaterials(on: root)
    }

    private static func addHFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFXStems(on root: SCNNode) {
        if root.childNode(withName: "htHFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFXBees(on root: SCNNode) {
        if root.childNode(withName: "htHFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFXDew(on root: SCNNode) {
        if root.childNode(withName: "htHFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFXStone(on root: SCNNode) {
        if root.childNode(withName: "htHFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFXBase(on root: SCNNode) {
        if root.childNode(withName: "htHFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
