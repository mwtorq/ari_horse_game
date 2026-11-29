import SceneKit
import UIKit

/// Soft HT SoftNumberBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMNBlooms(on: root)
        addIMNStems(on: root)
        addIMNLeaves(on: root)
        addIMNBees(on: root)
        addIMNDew(on: root)
        addIMNGrass(on: root)
        addIMNButterfly(on: root)
        addIMNStone(on: root)
        addIMNSoil(on: root)
        addIMNCloth(on: root)
        addIMNBase(on: root)
        addIMNShadow(on: root)
        polishSoftNumberBagBarnMossCrestMaterials(on: root)
    }

    private static func addIMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMNStems(on root: SCNNode) {
        if root.childNode(withName: "htIMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMNBees(on root: SCNNode) {
        if root.childNode(withName: "htIMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMNDew(on root: SCNNode) {
        if root.childNode(withName: "htIMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMNStone(on root: SCNNode) {
        if root.childNode(withName: "htIMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMNBase(on root: SCNNode) {
        if root.childNode(withName: "htIMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNumberBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
