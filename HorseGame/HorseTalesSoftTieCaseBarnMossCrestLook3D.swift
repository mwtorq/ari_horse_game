import SceneKit
import UIKit

/// Soft HT SoftTieCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMBBlooms(on: root)
        addIMBStems(on: root)
        addIMBLeaves(on: root)
        addIMBBees(on: root)
        addIMBDew(on: root)
        addIMBGrass(on: root)
        addIMBButterfly(on: root)
        addIMBStone(on: root)
        addIMBSoil(on: root)
        addIMBCloth(on: root)
        addIMBBase(on: root)
        addIMBShadow(on: root)
        polishSoftTieCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMBStems(on root: SCNNode) {
        if root.childNode(withName: "htIMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMBBees(on root: SCNNode) {
        if root.childNode(withName: "htIMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMBDew(on root: SCNNode) {
        if root.childNode(withName: "htIMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMBStone(on root: SCNNode) {
        if root.childNode(withName: "htIMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMBBase(on root: SCNNode) {
        if root.childNode(withName: "htIMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTieCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
