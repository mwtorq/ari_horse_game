import SceneKit
import UIKit

/// Soft HT SoftWireBrushWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireBrushWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHMBlooms(on: root)
        addEHMStems(on: root)
        addEHMLeaves(on: root)
        addEHMBees(on: root)
        addEHMDew(on: root)
        addEHMGrass(on: root)
        addEHMButterfly(on: root)
        addEHMStone(on: root)
        addEHMSoil(on: root)
        addEHMCloth(on: root)
        addEHMBase(on: root)
        addEHMShadow(on: root)
        polishSoftWireBrushWeldMossCrestMaterials(on: root)
    }

    private static func addEHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireBrushWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHMStems(on root: SCNNode) {
        if root.childNode(withName: "htEHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireBrushWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireBrushWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHMBees(on root: SCNNode) {
        if root.childNode(withName: "htEHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireBrushWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHMDew(on root: SCNNode) {
        if root.childNode(withName: "htEHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireBrushWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireBrushWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireBrushWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHMStone(on root: SCNNode) {
        if root.childNode(withName: "htEHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireBrushWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHMBase(on root: SCNNode) {
        if root.childNode(withName: "htEHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWireBrushWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireBrushWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
