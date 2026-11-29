import SceneKit
import UIKit

/// Soft HT SoftJawHarpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJawHarpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJkuBlooms(on: root)
        addJkuStems(on: root)
        addJkuLeaves(on: root)
        addJkuBees(on: root)
        addJkuDew(on: root)
        addJkuGrass(on: root)
        addJkuButterfly(on: root)
        addJkuStone(on: root)
        addJkuSoil(on: root)
        addJkuCloth(on: root)
        addJkuBase(on: root)
        addJkuShadow(on: root)
        polishSoftJawHarpMossCrestMaterials(on: root)
    }

    private static func addJkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJawHarpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJkuStems(on root: SCNNode) {
        if root.childNode(withName: "htJkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJawHarpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJawHarpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJkuBees(on root: SCNNode) {
        if root.childNode(withName: "htJkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJawHarpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJkuDew(on root: SCNNode) {
        if root.childNode(withName: "htJkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJawHarpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htJkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJawHarpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJawHarpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJkuStone(on root: SCNNode) {
        if root.childNode(withName: "htJkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJawHarpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htJkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJawHarpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htJkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJawHarpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJkuBase(on root: SCNNode) {
        if root.childNode(withName: "htJkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJawHarpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htJkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJkuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJawHarpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJawHarpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
