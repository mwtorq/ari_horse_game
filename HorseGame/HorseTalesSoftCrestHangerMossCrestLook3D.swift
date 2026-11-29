import SceneKit
import UIKit

/// Soft HT SoftCrestHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVNBlooms(on: root)
        addJVNStems(on: root)
        addJVNLeaves(on: root)
        addJVNBees(on: root)
        addJVNDew(on: root)
        addJVNGrass(on: root)
        addJVNButterfly(on: root)
        addJVNStone(on: root)
        addJVNSoil(on: root)
        addJVNCloth(on: root)
        addJVNBase(on: root)
        addJVNShadow(on: root)
        polishSoftCrestHangerMossCrestMaterials(on: root)
    }

    private static func addJVNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVNStems(on root: SCNNode) {
        if root.childNode(withName: "htJVNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVNBees(on root: SCNNode) {
        if root.childNode(withName: "htJVNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVNDew(on root: SCNNode) {
        if root.childNode(withName: "htJVNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVNStone(on root: SCNNode) {
        if root.childNode(withName: "htJVNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVNBase(on root: SCNNode) {
        if root.childNode(withName: "htJVNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrestHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
