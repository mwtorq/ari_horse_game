import SceneKit
import UIKit

/// Soft HT SoftMAPPBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMAPPBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXNBlooms(on: root)
        addEXNStems(on: root)
        addEXNLeaves(on: root)
        addEXNBees(on: root)
        addEXNDew(on: root)
        addEXNGrass(on: root)
        addEXNButterfly(on: root)
        addEXNStone(on: root)
        addEXNSoil(on: root)
        addEXNCloth(on: root)
        addEXNBase(on: root)
        addEXNShadow(on: root)
        polishSoftMAPPBottleMossCrestMaterials(on: root)
    }

    private static func addEXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMAPPBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXNStems(on root: SCNNode) {
        if root.childNode(withName: "htEXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMAPPBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMAPPBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXNBees(on root: SCNNode) {
        if root.childNode(withName: "htEXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMAPPBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXNDew(on root: SCNNode) {
        if root.childNode(withName: "htEXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMAPPBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMAPPBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMAPPBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXNStone(on root: SCNNode) {
        if root.childNode(withName: "htEXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMAPPBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMAPPBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMAPPBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXNBase(on root: SCNNode) {
        if root.childNode(withName: "htEXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMAPPBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMAPPBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMAPPBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
