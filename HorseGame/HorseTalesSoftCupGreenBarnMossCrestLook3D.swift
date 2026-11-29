import SceneKit
import UIKit

/// Soft HT SoftCupGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCNBlooms(on: root)
        addJCNStems(on: root)
        addJCNLeaves(on: root)
        addJCNBees(on: root)
        addJCNDew(on: root)
        addJCNGrass(on: root)
        addJCNButterfly(on: root)
        addJCNStone(on: root)
        addJCNSoil(on: root)
        addJCNCloth(on: root)
        addJCNBase(on: root)
        addJCNShadow(on: root)
        polishSoftCupGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCNStems(on root: SCNNode) {
        if root.childNode(withName: "htJCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCNBees(on root: SCNNode) {
        if root.childNode(withName: "htJCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCNDew(on root: SCNNode) {
        if root.childNode(withName: "htJCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCNStone(on root: SCNNode) {
        if root.childNode(withName: "htJCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCNBase(on root: SCNNode) {
        if root.childNode(withName: "htJCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCupGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
