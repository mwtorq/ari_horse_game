import SceneKit
import UIKit

/// Soft HT SoftSealGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJXBlooms(on: root)
        addJJXStems(on: root)
        addJJXLeaves(on: root)
        addJJXBees(on: root)
        addJJXDew(on: root)
        addJJXGrass(on: root)
        addJJXButterfly(on: root)
        addJJXStone(on: root)
        addJJXSoil(on: root)
        addJJXCloth(on: root)
        addJJXBase(on: root)
        addJJXShadow(on: root)
        polishSoftSealGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJXStems(on root: SCNNode) {
        if root.childNode(withName: "htJJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJXBees(on root: SCNNode) {
        if root.childNode(withName: "htJJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJXDew(on root: SCNNode) {
        if root.childNode(withName: "htJJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJXStone(on root: SCNNode) {
        if root.childNode(withName: "htJJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJXBase(on root: SCNNode) {
        if root.childNode(withName: "htJJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
