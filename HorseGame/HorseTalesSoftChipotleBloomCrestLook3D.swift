import SceneKit
import UIKit

/// Soft HT SoftChipotleBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChipotleBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUssBlooms(on: root)
        addUssStems(on: root)
        addUssLeaves(on: root)
        addUssBees(on: root)
        addUssDew(on: root)
        addUssGrass(on: root)
        addUssButterfly(on: root)
        addUssStone(on: root)
        addUssSoil(on: root)
        addUssCloth(on: root)
        addUssBase(on: root)
        addUssShadow(on: root)
        polishSoftChipotleBloomCrestMaterials(on: root)
    }

    private static func addUssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChipotleBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUssStems(on root: SCNNode) {
        if root.childNode(withName: "htUssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChipotleBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChipotleBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUssBees(on root: SCNNode) {
        if root.childNode(withName: "htUssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChipotleBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUssDew(on root: SCNNode) {
        if root.childNode(withName: "htUssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChipotleBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUssGrass(on root: SCNNode) {
        if root.childNode(withName: "htUssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChipotleBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChipotleBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUssStone(on root: SCNNode) {
        if root.childNode(withName: "htUssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChipotleBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUssSoil(on root: SCNNode) {
        if root.childNode(withName: "htUssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChipotleBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUssCloth(on root: SCNNode) {
        if root.childNode(withName: "htUssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChipotleBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUssBase(on root: SCNNode) {
        if root.childNode(withName: "htUssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChipotleBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUssShadow(on root: SCNNode) {
        if root.childNode(withName: "htUssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUssShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChipotleBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChipotleBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
