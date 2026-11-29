import SceneKit
import UIKit

/// Soft HT SoftPrairieRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOJBlooms(on: root)
        addAOJStems(on: root)
        addAOJLeaves(on: root)
        addAOJBees(on: root)
        addAOJDew(on: root)
        addAOJGrass(on: root)
        addAOJButterfly(on: root)
        addAOJStone(on: root)
        addAOJSoil(on: root)
        addAOJCloth(on: root)
        addAOJBase(on: root)
        addAOJShadow(on: root)
        polishSoftPrairieRoseMossCrestMaterials(on: root)
    }

    private static func addAOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOJStems(on root: SCNNode) {
        if root.childNode(withName: "htAOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOJBees(on root: SCNNode) {
        if root.childNode(withName: "htAOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOJDew(on root: SCNNode) {
        if root.childNode(withName: "htAOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOJStone(on root: SCNNode) {
        if root.childNode(withName: "htAOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOJBase(on root: SCNNode) {
        if root.childNode(withName: "htAOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
