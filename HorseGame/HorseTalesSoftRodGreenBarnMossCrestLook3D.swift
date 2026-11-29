import SceneKit
import UIKit

/// Soft HT SoftRodGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKINBlooms(on: root)
        addKINStems(on: root)
        addKINLeaves(on: root)
        addKINBees(on: root)
        addKINDew(on: root)
        addKINGrass(on: root)
        addKINButterfly(on: root)
        addKINStone(on: root)
        addKINSoil(on: root)
        addKINCloth(on: root)
        addKINBase(on: root)
        addKINShadow(on: root)
        polishSoftRodGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKINStems(on root: SCNNode) {
        if root.childNode(withName: "htKINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKINBees(on root: SCNNode) {
        if root.childNode(withName: "htKINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKINDew(on root: SCNNode) {
        if root.childNode(withName: "htKINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKINGrass(on root: SCNNode) {
        if root.childNode(withName: "htKINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKINStone(on root: SCNNode) {
        if root.childNode(withName: "htKINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKINSoil(on root: SCNNode) {
        if root.childNode(withName: "htKINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKINCloth(on root: SCNNode) {
        if root.childNode(withName: "htKINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKINBase(on root: SCNNode) {
        if root.childNode(withName: "htKINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKINShadow(on root: SCNNode) {
        if root.childNode(withName: "htKINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKINShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRodGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
