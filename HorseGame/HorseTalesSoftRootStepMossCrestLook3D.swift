import SceneKit
import UIKit

/// Soft HT SoftRootStepMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRootStepMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDbmBlooms(on: root)
        addDbmStems(on: root)
        addDbmLeaves(on: root)
        addDbmBees(on: root)
        addDbmDew(on: root)
        addDbmGrass(on: root)
        addDbmButterfly(on: root)
        addDbmStone(on: root)
        addDbmSoil(on: root)
        addDbmCloth(on: root)
        addDbmBase(on: root)
        addDbmShadow(on: root)
        polishSoftRootStepMossCrestMaterials(on: root)
    }

    private static func addDbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRootStepMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbmStems(on root: SCNNode) {
        if root.childNode(withName: "htDbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRootStepMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRootStepMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbmBees(on root: SCNNode) {
        if root.childNode(withName: "htDbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRootStepMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbmDew(on root: SCNNode) {
        if root.childNode(withName: "htDbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRootStepMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRootStepMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRootStepMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbmStone(on root: SCNNode) {
        if root.childNode(withName: "htDbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRootStepMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRootStepMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRootStepMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbmBase(on root: SCNNode) {
        if root.childNode(withName: "htDbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRootStepMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRootStepMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRootStepMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
