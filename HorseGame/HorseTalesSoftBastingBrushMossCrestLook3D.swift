import SceneKit
import UIKit

/// Soft HT SoftBastingBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBastingBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXLBlooms(on: root)
        addDXLStems(on: root)
        addDXLLeaves(on: root)
        addDXLBees(on: root)
        addDXLDew(on: root)
        addDXLGrass(on: root)
        addDXLButterfly(on: root)
        addDXLStone(on: root)
        addDXLSoil(on: root)
        addDXLCloth(on: root)
        addDXLBase(on: root)
        addDXLShadow(on: root)
        polishSoftBastingBrushMossCrestMaterials(on: root)
    }

    private static func addDXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBastingBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXLStems(on root: SCNNode) {
        if root.childNode(withName: "htDXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBastingBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBastingBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXLBees(on root: SCNNode) {
        if root.childNode(withName: "htDXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBastingBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXLDew(on root: SCNNode) {
        if root.childNode(withName: "htDXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBastingBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBastingBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBastingBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXLStone(on root: SCNNode) {
        if root.childNode(withName: "htDXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBastingBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBastingBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBastingBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXLBase(on root: SCNNode) {
        if root.childNode(withName: "htDXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBastingBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBastingBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBastingBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
