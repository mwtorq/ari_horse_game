import SceneKit
import UIKit

/// Soft HT SoftKnockoutBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnockoutBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWDBlooms(on: root)
        addEWDStems(on: root)
        addEWDLeaves(on: root)
        addEWDBees(on: root)
        addEWDDew(on: root)
        addEWDGrass(on: root)
        addEWDButterfly(on: root)
        addEWDStone(on: root)
        addEWDSoil(on: root)
        addEWDCloth(on: root)
        addEWDBase(on: root)
        addEWDShadow(on: root)
        polishSoftKnockoutBodyMossCrestMaterials(on: root)
    }

    private static func addEWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnockoutBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWDStems(on root: SCNNode) {
        if root.childNode(withName: "htEWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnockoutBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnockoutBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWDBees(on root: SCNNode) {
        if root.childNode(withName: "htEWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnockoutBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWDDew(on root: SCNNode) {
        if root.childNode(withName: "htEWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnockoutBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnockoutBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnockoutBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWDStone(on root: SCNNode) {
        if root.childNode(withName: "htEWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnockoutBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKnockoutBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKnockoutBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWDBase(on root: SCNNode) {
        if root.childNode(withName: "htEWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKnockoutBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKnockoutBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnockoutBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
