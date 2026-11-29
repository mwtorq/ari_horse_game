import SceneKit
import UIKit

/// Soft HT SoftFlyWipeShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyWipeShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAXBlooms(on: root)
        addGAXStems(on: root)
        addGAXLeaves(on: root)
        addGAXBees(on: root)
        addGAXDew(on: root)
        addGAXGrass(on: root)
        addGAXButterfly(on: root)
        addGAXStone(on: root)
        addGAXSoil(on: root)
        addGAXCloth(on: root)
        addGAXBase(on: root)
        addGAXShadow(on: root)
        polishSoftFlyWipeShowBarnMossCrestMaterials(on: root)
    }

    private static func addGAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyWipeShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAXStems(on root: SCNNode) {
        if root.childNode(withName: "htGAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyWipeShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyWipeShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAXBees(on root: SCNNode) {
        if root.childNode(withName: "htGAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyWipeShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAXDew(on root: SCNNode) {
        if root.childNode(withName: "htGAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyWipeShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyWipeShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyWipeShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAXStone(on root: SCNNode) {
        if root.childNode(withName: "htGAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyWipeShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyWipeShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyWipeShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAXBase(on root: SCNNode) {
        if root.childNode(withName: "htGAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyWipeShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlyWipeShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyWipeShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
