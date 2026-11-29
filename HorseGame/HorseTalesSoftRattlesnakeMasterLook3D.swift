import SceneKit
import UIKit

/// Soft HT SoftRattlesnakeMaster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRattlesnakeMasterLook3D {

    static func applyAll(on root: SCNNode) {
        addRtmBlooms(on: root)
        addRtmStems(on: root)
        addRtmLeaves(on: root)
        addRtmBees(on: root)
        addRtmDew(on: root)
        addRtmGrass(on: root)
        addRtmButterfly(on: root)
        addRtmStone(on: root)
        addRtmSoil(on: root)
        addRtmCloth(on: root)
        addRtmBase(on: root)
        addRtmShadow(on: root)
        polishSoftRattlesnakeMasterMaterials(on: root)
    }

    private static func addRtmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRtmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRattlesnakeMasterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtmStems(on root: SCNNode) {
        if root.childNode(withName: "htRtmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRattlesnakeMasterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRtmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRattlesnakeMasterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRtmBees(on root: SCNNode) {
        if root.childNode(withName: "htRtmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRattlesnakeMasterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtmDew(on root: SCNNode) {
        if root.childNode(withName: "htRtmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRattlesnakeMasterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRtmGrass(on root: SCNNode) {
        if root.childNode(withName: "htRtmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRattlesnakeMasterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRtmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRtmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRattlesnakeMasterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRtmStone(on root: SCNNode) {
        if root.childNode(withName: "htRtmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRattlesnakeMasterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRtmSoil(on root: SCNNode) {
        if root.childNode(withName: "htRtmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRattlesnakeMasterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtmCloth(on root: SCNNode) {
        if root.childNode(withName: "htRtmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRattlesnakeMasterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtmBase(on root: SCNNode) {
        if root.childNode(withName: "htRtmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRattlesnakeMasterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRtmShadow(on root: SCNNode) {
        if root.childNode(withName: "htRtmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRtmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRattlesnakeMasterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRattlesnakeMasterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
