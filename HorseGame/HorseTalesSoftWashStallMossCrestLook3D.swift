import SceneKit
import UIKit

/// Soft HT SoftWashStallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashStallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmkBlooms(on: root)
        addGmkStems(on: root)
        addGmkLeaves(on: root)
        addGmkBees(on: root)
        addGmkDew(on: root)
        addGmkGrass(on: root)
        addGmkButterfly(on: root)
        addGmkStone(on: root)
        addGmkSoil(on: root)
        addGmkCloth(on: root)
        addGmkBase(on: root)
        addGmkShadow(on: root)
        polishSoftWashStallMossCrestMaterials(on: root)
    }

    private static func addGmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashStallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmkStems(on root: SCNNode) {
        if root.childNode(withName: "htGmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashStallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashStallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmkBees(on root: SCNNode) {
        if root.childNode(withName: "htGmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashStallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmkDew(on root: SCNNode) {
        if root.childNode(withName: "htGmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashStallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashStallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashStallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmkStone(on root: SCNNode) {
        if root.childNode(withName: "htGmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashStallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashStallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashStallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmkBase(on root: SCNNode) {
        if root.childNode(withName: "htGmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashStallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmkShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWashStallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashStallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
