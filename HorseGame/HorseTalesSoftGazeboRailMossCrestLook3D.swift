import SceneKit
import UIKit

/// Soft HT SoftGazeboRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGazeboRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNsxBlooms(on: root)
        addNsxStems(on: root)
        addNsxLeaves(on: root)
        addNsxBees(on: root)
        addNsxDew(on: root)
        addNsxGrass(on: root)
        addNsxButterfly(on: root)
        addNsxStone(on: root)
        addNsxSoil(on: root)
        addNsxCloth(on: root)
        addNsxBase(on: root)
        addNsxShadow(on: root)
        polishSoftGazeboRailMossCrestMaterials(on: root)
    }

    private static func addNsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGazeboRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsxStems(on root: SCNNode) {
        if root.childNode(withName: "htNsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGazeboRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGazeboRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNsxBees(on root: SCNNode) {
        if root.childNode(withName: "htNsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGazeboRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsxDew(on root: SCNNode) {
        if root.childNode(withName: "htNsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGazeboRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htNsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGazeboRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGazeboRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsxStone(on root: SCNNode) {
        if root.childNode(withName: "htNsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGazeboRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htNsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGazeboRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htNsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGazeboRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsxBase(on root: SCNNode) {
        if root.childNode(withName: "htNsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGazeboRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htNsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGazeboRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGazeboRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
