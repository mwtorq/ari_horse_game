import SceneKit
import UIKit

/// Soft HT SoftPregCheckSleeveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPregCheckSleeveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFCBlooms(on: root)
        addGFCStems(on: root)
        addGFCLeaves(on: root)
        addGFCBees(on: root)
        addGFCDew(on: root)
        addGFCGrass(on: root)
        addGFCButterfly(on: root)
        addGFCStone(on: root)
        addGFCSoil(on: root)
        addGFCCloth(on: root)
        addGFCBase(on: root)
        addGFCShadow(on: root)
        polishSoftPregCheckSleeveMossCrestMaterials(on: root)
    }

    private static func addGFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPregCheckSleeveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFCStems(on root: SCNNode) {
        if root.childNode(withName: "htGFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPregCheckSleeveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPregCheckSleeveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFCBees(on root: SCNNode) {
        if root.childNode(withName: "htGFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPregCheckSleeveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFCDew(on root: SCNNode) {
        if root.childNode(withName: "htGFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPregCheckSleeveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPregCheckSleeveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPregCheckSleeveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFCStone(on root: SCNNode) {
        if root.childNode(withName: "htGFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPregCheckSleeveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPregCheckSleeveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPregCheckSleeveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFCBase(on root: SCNNode) {
        if root.childNode(withName: "htGFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPregCheckSleeveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPregCheckSleeveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPregCheckSleeveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
