import SceneKit
import UIKit

/// Soft HT SoftUplandRiceRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUplandRiceRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEYBlooms(on: root)
        addAEYStems(on: root)
        addAEYLeaves(on: root)
        addAEYBees(on: root)
        addAEYDew(on: root)
        addAEYGrass(on: root)
        addAEYButterfly(on: root)
        addAEYStone(on: root)
        addAEYSoil(on: root)
        addAEYCloth(on: root)
        addAEYBase(on: root)
        addAEYShadow(on: root)
        polishSoftUplandRiceRowMossCrestMaterials(on: root)
    }

    private static func addAEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUplandRiceRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEYStems(on root: SCNNode) {
        if root.childNode(withName: "htAEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUplandRiceRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUplandRiceRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEYBees(on root: SCNNode) {
        if root.childNode(withName: "htAEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUplandRiceRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEYDew(on root: SCNNode) {
        if root.childNode(withName: "htAEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUplandRiceRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUplandRiceRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUplandRiceRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEYStone(on root: SCNNode) {
        if root.childNode(withName: "htAEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUplandRiceRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUplandRiceRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUplandRiceRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEYBase(on root: SCNNode) {
        if root.childNode(withName: "htAEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUplandRiceRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUplandRiceRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUplandRiceRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
