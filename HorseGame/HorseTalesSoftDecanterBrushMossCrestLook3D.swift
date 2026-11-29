import SceneKit
import UIKit

/// Soft HT SoftDecanterBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDecanterBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYDBlooms(on: root)
        addDYDStems(on: root)
        addDYDLeaves(on: root)
        addDYDBees(on: root)
        addDYDDew(on: root)
        addDYDGrass(on: root)
        addDYDButterfly(on: root)
        addDYDStone(on: root)
        addDYDSoil(on: root)
        addDYDCloth(on: root)
        addDYDBase(on: root)
        addDYDShadow(on: root)
        polishSoftDecanterBrushMossCrestMaterials(on: root)
    }

    private static func addDYDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDecanterBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYDStems(on root: SCNNode) {
        if root.childNode(withName: "htDYDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDecanterBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDecanterBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYDBees(on root: SCNNode) {
        if root.childNode(withName: "htDYDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDecanterBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYDDew(on root: SCNNode) {
        if root.childNode(withName: "htDYDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDecanterBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDecanterBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDecanterBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYDStone(on root: SCNNode) {
        if root.childNode(withName: "htDYDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDecanterBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDecanterBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDecanterBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYDBase(on root: SCNNode) {
        if root.childNode(withName: "htDYDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDecanterBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDecanterBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDecanterBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
