import SceneKit
import UIKit

/// Soft HT SoftStirrupLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWXBlooms(on: root)
        addHWXStems(on: root)
        addHWXLeaves(on: root)
        addHWXBees(on: root)
        addHWXDew(on: root)
        addHWXGrass(on: root)
        addHWXButterfly(on: root)
        addHWXStone(on: root)
        addHWXSoil(on: root)
        addHWXCloth(on: root)
        addHWXBase(on: root)
        addHWXShadow(on: root)
        polishSoftStirrupLabelMossCrestMaterials(on: root)
    }

    private static func addHWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWXStems(on root: SCNNode) {
        if root.childNode(withName: "htHWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWXBees(on root: SCNNode) {
        if root.childNode(withName: "htHWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWXDew(on root: SCNNode) {
        if root.childNode(withName: "htHWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWXStone(on root: SCNNode) {
        if root.childNode(withName: "htHWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWXBase(on root: SCNNode) {
        if root.childNode(withName: "htHWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
