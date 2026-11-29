import SceneKit
import UIKit

/// Soft HT SoftInkPotBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkPotBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLXBlooms(on: root)
        addJLXStems(on: root)
        addJLXLeaves(on: root)
        addJLXBees(on: root)
        addJLXDew(on: root)
        addJLXGrass(on: root)
        addJLXButterfly(on: root)
        addJLXStone(on: root)
        addJLXSoil(on: root)
        addJLXCloth(on: root)
        addJLXBase(on: root)
        addJLXShadow(on: root)
        polishSoftInkPotBarnMossCrestMaterials(on: root)
    }

    private static func addJLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkPotBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLXStems(on root: SCNNode) {
        if root.childNode(withName: "htJLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkPotBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkPotBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLXBees(on root: SCNNode) {
        if root.childNode(withName: "htJLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkPotBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLXDew(on root: SCNNode) {
        if root.childNode(withName: "htJLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkPotBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkPotBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkPotBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLXStone(on root: SCNNode) {
        if root.childNode(withName: "htJLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkPotBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkPotBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkPotBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLXBase(on root: SCNNode) {
        if root.childNode(withName: "htJLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkPotBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkPotBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkPotBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
