import SceneKit
import UIKit

/// Soft HT SoftAwardSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJANBlooms(on: root)
        addJANStems(on: root)
        addJANLeaves(on: root)
        addJANBees(on: root)
        addJANDew(on: root)
        addJANGrass(on: root)
        addJANButterfly(on: root)
        addJANStone(on: root)
        addJANSoil(on: root)
        addJANCloth(on: root)
        addJANBase(on: root)
        addJANShadow(on: root)
        polishSoftAwardSignBarnMossCrestMaterials(on: root)
    }

    private static func addJANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJANStems(on root: SCNNode) {
        if root.childNode(withName: "htJANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJANBees(on root: SCNNode) {
        if root.childNode(withName: "htJANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJANDew(on root: SCNNode) {
        if root.childNode(withName: "htJANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJANGrass(on root: SCNNode) {
        if root.childNode(withName: "htJANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJANStone(on root: SCNNode) {
        if root.childNode(withName: "htJANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJANSoil(on root: SCNNode) {
        if root.childNode(withName: "htJANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJANCloth(on root: SCNNode) {
        if root.childNode(withName: "htJANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJANBase(on root: SCNNode) {
        if root.childNode(withName: "htJANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJANShadow(on root: SCNNode) {
        if root.childNode(withName: "htJANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJANShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAwardSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
