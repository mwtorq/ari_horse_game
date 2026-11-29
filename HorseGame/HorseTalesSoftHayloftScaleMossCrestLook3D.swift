import SceneKit
import UIKit

/// Soft HT SoftHayloftScaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftScaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTNBlooms(on: root)
        addGTNStems(on: root)
        addGTNLeaves(on: root)
        addGTNBees(on: root)
        addGTNDew(on: root)
        addGTNGrass(on: root)
        addGTNButterfly(on: root)
        addGTNStone(on: root)
        addGTNSoil(on: root)
        addGTNCloth(on: root)
        addGTNBase(on: root)
        addGTNShadow(on: root)
        polishSoftHayloftScaleMossCrestMaterials(on: root)
    }

    private static func addGTNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftScaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTNStems(on root: SCNNode) {
        if root.childNode(withName: "htGTNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftScaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftScaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTNBees(on root: SCNNode) {
        if root.childNode(withName: "htGTNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftScaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTNDew(on root: SCNNode) {
        if root.childNode(withName: "htGTNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftScaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftScaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftScaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTNStone(on root: SCNNode) {
        if root.childNode(withName: "htGTNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftScaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftScaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftScaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTNBase(on root: SCNNode) {
        if root.childNode(withName: "htGTNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftScaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftScaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftScaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
