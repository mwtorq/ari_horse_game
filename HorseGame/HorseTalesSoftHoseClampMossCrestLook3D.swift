import SceneKit
import UIKit

/// Soft HT SoftHoseClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRNBlooms(on: root)
        addCRNStems(on: root)
        addCRNLeaves(on: root)
        addCRNBees(on: root)
        addCRNDew(on: root)
        addCRNGrass(on: root)
        addCRNButterfly(on: root)
        addCRNStone(on: root)
        addCRNSoil(on: root)
        addCRNCloth(on: root)
        addCRNBase(on: root)
        addCRNShadow(on: root)
        polishSoftHoseClampMossCrestMaterials(on: root)
    }

    private static func addCRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRNStems(on root: SCNNode) {
        if root.childNode(withName: "htCRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRNBees(on root: SCNNode) {
        if root.childNode(withName: "htCRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRNDew(on root: SCNNode) {
        if root.childNode(withName: "htCRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRNStone(on root: SCNNode) {
        if root.childNode(withName: "htCRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoseClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoseClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRNBase(on root: SCNNode) {
        if root.childNode(withName: "htCRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoseClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoseClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
