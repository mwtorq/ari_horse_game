import SceneKit
import UIKit

/// Soft HT SoftTrophyHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPNBlooms(on: root)
        addIPNStems(on: root)
        addIPNLeaves(on: root)
        addIPNBees(on: root)
        addIPNDew(on: root)
        addIPNGrass(on: root)
        addIPNButterfly(on: root)
        addIPNStone(on: root)
        addIPNSoil(on: root)
        addIPNCloth(on: root)
        addIPNBase(on: root)
        addIPNShadow(on: root)
        polishSoftTrophyHangerMossCrestMaterials(on: root)
    }

    private static func addIPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPNStems(on root: SCNNode) {
        if root.childNode(withName: "htIPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPNBees(on root: SCNNode) {
        if root.childNode(withName: "htIPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPNDew(on root: SCNNode) {
        if root.childNode(withName: "htIPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPNStone(on root: SCNNode) {
        if root.childNode(withName: "htIPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPNBase(on root: SCNNode) {
        if root.childNode(withName: "htIPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
