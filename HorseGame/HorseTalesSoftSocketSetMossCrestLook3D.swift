import SceneKit
import UIKit

/// Soft HT SoftSocketSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSocketSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVNBlooms(on: root)
        addCVNStems(on: root)
        addCVNLeaves(on: root)
        addCVNBees(on: root)
        addCVNDew(on: root)
        addCVNGrass(on: root)
        addCVNButterfly(on: root)
        addCVNStone(on: root)
        addCVNSoil(on: root)
        addCVNCloth(on: root)
        addCVNBase(on: root)
        addCVNShadow(on: root)
        polishSoftSocketSetMossCrestMaterials(on: root)
    }

    private static func addCVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSocketSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVNStems(on root: SCNNode) {
        if root.childNode(withName: "htCVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSocketSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSocketSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVNBees(on root: SCNNode) {
        if root.childNode(withName: "htCVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSocketSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVNDew(on root: SCNNode) {
        if root.childNode(withName: "htCVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSocketSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSocketSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSocketSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVNStone(on root: SCNNode) {
        if root.childNode(withName: "htCVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSocketSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSocketSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSocketSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVNBase(on root: SCNNode) {
        if root.childNode(withName: "htCVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSocketSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSocketSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSocketSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
