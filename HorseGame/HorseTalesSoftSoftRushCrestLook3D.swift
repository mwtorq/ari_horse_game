import SceneKit
import UIKit

/// Soft HT SoftSoftRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAggBlooms(on: root)
        addAggStems(on: root)
        addAggLeaves(on: root)
        addAggBees(on: root)
        addAggDew(on: root)
        addAggGrass(on: root)
        addAggButterfly(on: root)
        addAggStone(on: root)
        addAggSoil(on: root)
        addAggCloth(on: root)
        addAggBase(on: root)
        addAggShadow(on: root)
        polishSoftSoftRushCrestMaterials(on: root)
    }

    private static func addAggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAggStems(on root: SCNNode) {
        if root.childNode(withName: "htAggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAggBees(on root: SCNNode) {
        if root.childNode(withName: "htAggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAggDew(on root: SCNNode) {
        if root.childNode(withName: "htAggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAggGrass(on root: SCNNode) {
        if root.childNode(withName: "htAggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAggStone(on root: SCNNode) {
        if root.childNode(withName: "htAggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAggSoil(on root: SCNNode) {
        if root.childNode(withName: "htAggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoftRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAggCloth(on root: SCNNode) {
        if root.childNode(withName: "htAggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoftRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAggBase(on root: SCNNode) {
        if root.childNode(withName: "htAggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoftRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAggShadow(on root: SCNNode) {
        if root.childNode(withName: "htAggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAggShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSoftRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
