import SceneKit
import UIKit

/// Soft HT SoftFlaggingTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlaggingTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZXBlooms(on: root)
        addCZXStems(on: root)
        addCZXLeaves(on: root)
        addCZXBees(on: root)
        addCZXDew(on: root)
        addCZXGrass(on: root)
        addCZXButterfly(on: root)
        addCZXStone(on: root)
        addCZXSoil(on: root)
        addCZXCloth(on: root)
        addCZXBase(on: root)
        addCZXShadow(on: root)
        polishSoftFlaggingTapeMossCrestMaterials(on: root)
    }

    private static func addCZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlaggingTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZXStems(on root: SCNNode) {
        if root.childNode(withName: "htCZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlaggingTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlaggingTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZXBees(on root: SCNNode) {
        if root.childNode(withName: "htCZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlaggingTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZXDew(on root: SCNNode) {
        if root.childNode(withName: "htCZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlaggingTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlaggingTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlaggingTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZXStone(on root: SCNNode) {
        if root.childNode(withName: "htCZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlaggingTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaggingTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaggingTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZXBase(on root: SCNNode) {
        if root.childNode(withName: "htCZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaggingTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlaggingTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlaggingTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
