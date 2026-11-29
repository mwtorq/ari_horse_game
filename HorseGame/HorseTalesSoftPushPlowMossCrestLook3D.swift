import SceneKit
import UIKit

/// Soft HT SoftPushPlowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPushPlowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMNBlooms(on: root)
        addDMNStems(on: root)
        addDMNLeaves(on: root)
        addDMNBees(on: root)
        addDMNDew(on: root)
        addDMNGrass(on: root)
        addDMNButterfly(on: root)
        addDMNStone(on: root)
        addDMNSoil(on: root)
        addDMNCloth(on: root)
        addDMNBase(on: root)
        addDMNShadow(on: root)
        polishSoftPushPlowMossCrestMaterials(on: root)
    }

    private static func addDMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPushPlowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMNStems(on root: SCNNode) {
        if root.childNode(withName: "htDMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPushPlowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPushPlowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMNBees(on root: SCNNode) {
        if root.childNode(withName: "htDMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPushPlowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMNDew(on root: SCNNode) {
        if root.childNode(withName: "htDMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPushPlowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPushPlowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPushPlowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMNStone(on root: SCNNode) {
        if root.childNode(withName: "htDMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPushPlowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPushPlowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPushPlowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMNBase(on root: SCNNode) {
        if root.childNode(withName: "htDMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPushPlowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMNShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPushPlowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPushPlowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
