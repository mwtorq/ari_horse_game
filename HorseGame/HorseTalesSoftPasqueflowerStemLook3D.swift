import SceneKit
import UIKit

/// Soft HT SoftPasqueflowerStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasqueflowerStemLook3D {

    static func applyAll(on root: SCNNode) {
        addPqsBlooms(on: root)
        addPqsStems(on: root)
        addPqsLeaves(on: root)
        addPqsBees(on: root)
        addPqsDew(on: root)
        addPqsGrass(on: root)
        addPqsButterfly(on: root)
        addPqsStone(on: root)
        addPqsSoil(on: root)
        addPqsCloth(on: root)
        addPqsBase(on: root)
        addPqsShadow(on: root)
        polishSoftPasqueflowerStemMaterials(on: root)
    }

    private static func addPqsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasqueflowerStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqsStems(on root: SCNNode) {
        if root.childNode(withName: "htPqsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasqueflowerStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasqueflowerStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqsBees(on root: SCNNode) {
        if root.childNode(withName: "htPqsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasqueflowerStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqsDew(on root: SCNNode) {
        if root.childNode(withName: "htPqsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasqueflowerStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqsGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasqueflowerStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasqueflowerStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqsStone(on root: SCNNode) {
        if root.childNode(withName: "htPqsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasqueflowerStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqsSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqsCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqsBase(on root: SCNNode) {
        if root.childNode(withName: "htPqsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqsShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasqueflowerStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
