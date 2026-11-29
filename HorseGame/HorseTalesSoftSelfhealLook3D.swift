import SceneKit
import UIKit

/// Soft HT SoftSelfheal accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSelfhealLook3D {

    static func applyAll(on root: SCNNode) {
        addSfhBlooms(on: root)
        addSfhStems(on: root)
        addSfhLeaves(on: root)
        addSfhBees(on: root)
        addSfhDew(on: root)
        addSfhGrass(on: root)
        addSfhButterfly(on: root)
        addSfhStone(on: root)
        addSfhSoil(on: root)
        addSfhCloth(on: root)
        addSfhBase(on: root)
        addSfhShadow(on: root)
        polishSoftSelfhealMaterials(on: root)
    }

    private static func addSfhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSelfhealBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfhStems(on root: SCNNode) {
        if root.childNode(withName: "htSfhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSelfhealStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSelfhealLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfhBees(on root: SCNNode) {
        if root.childNode(withName: "htSfhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSelfhealBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfhDew(on root: SCNNode) {
        if root.childNode(withName: "htSfhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSelfhealDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfhGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSelfhealGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSelfhealButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfhStone(on root: SCNNode) {
        if root.childNode(withName: "htSfhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSelfhealStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfhSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSelfhealSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfhCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSelfhealCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfhBase(on root: SCNNode) {
        if root.childNode(withName: "htSfhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSelfhealBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfhShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSelfhealShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSelfhealMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
