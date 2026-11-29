import SceneKit
import UIKit

/// Soft HT SoftHotCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCNBlooms(on: root)
        addCCNStems(on: root)
        addCCNLeaves(on: root)
        addCCNBees(on: root)
        addCCNDew(on: root)
        addCCNGrass(on: root)
        addCCNButterfly(on: root)
        addCCNStone(on: root)
        addCCNSoil(on: root)
        addCCNCloth(on: root)
        addCCNBase(on: root)
        addCCNShadow(on: root)
        polishSoftHotCutterMossCrestMaterials(on: root)
    }

    private static func addCCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCNStems(on root: SCNNode) {
        if root.childNode(withName: "htCCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCNBees(on root: SCNNode) {
        if root.childNode(withName: "htCCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCNDew(on root: SCNNode) {
        if root.childNode(withName: "htCCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCNStone(on root: SCNNode) {
        if root.childNode(withName: "htCCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCNBase(on root: SCNNode) {
        if root.childNode(withName: "htCCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
