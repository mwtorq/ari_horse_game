import SceneKit
import UIKit

/// Soft HT SoftButterDishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterDishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAbvBlooms(on: root)
        addAbvStems(on: root)
        addAbvLeaves(on: root)
        addAbvBees(on: root)
        addAbvDew(on: root)
        addAbvGrass(on: root)
        addAbvButterfly(on: root)
        addAbvStone(on: root)
        addAbvSoil(on: root)
        addAbvCloth(on: root)
        addAbvBase(on: root)
        addAbvShadow(on: root)
        polishSoftButterDishMossCrestMaterials(on: root)
    }

    private static func addAbvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAbvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterDishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbvStems(on root: SCNNode) {
        if root.childNode(withName: "htAbvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterDishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAbvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterDishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAbvBees(on root: SCNNode) {
        if root.childNode(withName: "htAbvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterDishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbvDew(on root: SCNNode) {
        if root.childNode(withName: "htAbvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterDishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAbvGrass(on root: SCNNode) {
        if root.childNode(withName: "htAbvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterDishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAbvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAbvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterDishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbvStone(on root: SCNNode) {
        if root.childNode(withName: "htAbvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterDishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbvSoil(on root: SCNNode) {
        if root.childNode(withName: "htAbvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterDishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbvCloth(on root: SCNNode) {
        if root.childNode(withName: "htAbvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterDishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbvBase(on root: SCNNode) {
        if root.childNode(withName: "htAbvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterDishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbvShadow(on root: SCNNode) {
        if root.childNode(withName: "htAbvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbvShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterDishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterDishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
