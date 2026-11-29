import SceneKit
import UIKit

/// Soft HT SoftRetractorBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRetractorBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJXBlooms(on: root)
        addCJXStems(on: root)
        addCJXLeaves(on: root)
        addCJXBees(on: root)
        addCJXDew(on: root)
        addCJXGrass(on: root)
        addCJXButterfly(on: root)
        addCJXStone(on: root)
        addCJXSoil(on: root)
        addCJXCloth(on: root)
        addCJXBase(on: root)
        addCJXShadow(on: root)
        polishSoftRetractorBladeMossCrestMaterials(on: root)
    }

    private static func addCJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRetractorBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJXStems(on root: SCNNode) {
        if root.childNode(withName: "htCJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRetractorBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRetractorBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJXBees(on root: SCNNode) {
        if root.childNode(withName: "htCJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRetractorBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJXDew(on root: SCNNode) {
        if root.childNode(withName: "htCJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRetractorBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRetractorBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRetractorBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJXStone(on root: SCNNode) {
        if root.childNode(withName: "htCJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRetractorBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRetractorBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRetractorBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJXBase(on root: SCNNode) {
        if root.childNode(withName: "htCJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRetractorBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRetractorBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRetractorBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
