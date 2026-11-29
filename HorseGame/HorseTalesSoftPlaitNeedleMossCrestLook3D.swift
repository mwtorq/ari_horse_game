import SceneKit
import UIKit

/// Soft HT SoftPlaitNeedleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaitNeedleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCNBlooms(on: root)
        addBCNStems(on: root)
        addBCNLeaves(on: root)
        addBCNBees(on: root)
        addBCNDew(on: root)
        addBCNGrass(on: root)
        addBCNButterfly(on: root)
        addBCNStone(on: root)
        addBCNSoil(on: root)
        addBCNCloth(on: root)
        addBCNBase(on: root)
        addBCNShadow(on: root)
        polishSoftPlaitNeedleMossCrestMaterials(on: root)
    }

    private static func addBCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaitNeedleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCNStems(on root: SCNNode) {
        if root.childNode(withName: "htBCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaitNeedleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaitNeedleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCNBees(on root: SCNNode) {
        if root.childNode(withName: "htBCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaitNeedleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCNDew(on root: SCNNode) {
        if root.childNode(withName: "htBCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaitNeedleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaitNeedleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaitNeedleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCNStone(on root: SCNNode) {
        if root.childNode(withName: "htBCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaitNeedleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaitNeedleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaitNeedleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCNBase(on root: SCNNode) {
        if root.childNode(withName: "htBCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaitNeedleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCNShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaitNeedleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaitNeedleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
