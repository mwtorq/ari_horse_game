import SceneKit
import UIKit

/// Soft HT SoftBarnGutterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnGutterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOBBlooms(on: root)
        addGOBStems(on: root)
        addGOBLeaves(on: root)
        addGOBBees(on: root)
        addGOBDew(on: root)
        addGOBGrass(on: root)
        addGOBButterfly(on: root)
        addGOBStone(on: root)
        addGOBSoil(on: root)
        addGOBCloth(on: root)
        addGOBBase(on: root)
        addGOBShadow(on: root)
        polishSoftBarnGutterBarnMossCrestMaterials(on: root)
    }

    private static func addGOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnGutterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOBStems(on root: SCNNode) {
        if root.childNode(withName: "htGOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnGutterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnGutterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOBBees(on root: SCNNode) {
        if root.childNode(withName: "htGOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnGutterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOBDew(on root: SCNNode) {
        if root.childNode(withName: "htGOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnGutterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnGutterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnGutterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOBStone(on root: SCNNode) {
        if root.childNode(withName: "htGOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnGutterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnGutterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnGutterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOBBase(on root: SCNNode) {
        if root.childNode(withName: "htGOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnGutterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnGutterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnGutterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
