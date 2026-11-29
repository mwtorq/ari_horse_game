import SceneKit
import UIKit

/// Soft HT SoftInkShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLNBlooms(on: root)
        addJLNStems(on: root)
        addJLNLeaves(on: root)
        addJLNBees(on: root)
        addJLNDew(on: root)
        addJLNGrass(on: root)
        addJLNButterfly(on: root)
        addJLNStone(on: root)
        addJLNSoil(on: root)
        addJLNCloth(on: root)
        addJLNBase(on: root)
        addJLNShadow(on: root)
        polishSoftInkShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLNStems(on root: SCNNode) {
        if root.childNode(withName: "htJLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLNBees(on root: SCNNode) {
        if root.childNode(withName: "htJLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLNDew(on root: SCNNode) {
        if root.childNode(withName: "htJLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLNStone(on root: SCNNode) {
        if root.childNode(withName: "htJLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLNBase(on root: SCNNode) {
        if root.childNode(withName: "htJLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softInkShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
