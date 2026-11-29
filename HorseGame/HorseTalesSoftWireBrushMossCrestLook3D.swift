import SceneKit
import UIKit

/// Soft HT SoftWireBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEMBlooms(on: root)
        addCEMStems(on: root)
        addCEMLeaves(on: root)
        addCEMBees(on: root)
        addCEMDew(on: root)
        addCEMGrass(on: root)
        addCEMButterfly(on: root)
        addCEMStone(on: root)
        addCEMSoil(on: root)
        addCEMCloth(on: root)
        addCEMBase(on: root)
        addCEMShadow(on: root)
        polishSoftWireBrushMossCrestMaterials(on: root)
    }

    private static func addCEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEMStems(on root: SCNNode) {
        if root.childNode(withName: "htCEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEMBees(on root: SCNNode) {
        if root.childNode(withName: "htCEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEMDew(on root: SCNNode) {
        if root.childNode(withName: "htCEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEMStone(on root: SCNNode) {
        if root.childNode(withName: "htCEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEMBase(on root: SCNNode) {
        if root.childNode(withName: "htCEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
