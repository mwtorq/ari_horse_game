import SceneKit
import UIKit

/// Soft HT SoftRollerPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBORBlooms(on: root)
        addBORStems(on: root)
        addBORLeaves(on: root)
        addBORBees(on: root)
        addBORDew(on: root)
        addBORGrass(on: root)
        addBORButterfly(on: root)
        addBORStone(on: root)
        addBORSoil(on: root)
        addBORCloth(on: root)
        addBORBase(on: root)
        addBORShadow(on: root)
        polishSoftRollerPigeonMossCrestMaterials(on: root)
    }

    private static func addBORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBORStems(on root: SCNNode) {
        if root.childNode(withName: "htBORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBORBees(on root: SCNNode) {
        if root.childNode(withName: "htBORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBORDew(on root: SCNNode) {
        if root.childNode(withName: "htBORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBORGrass(on root: SCNNode) {
        if root.childNode(withName: "htBORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBORStone(on root: SCNNode) {
        if root.childNode(withName: "htBORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBORSoil(on root: SCNNode) {
        if root.childNode(withName: "htBORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBORCloth(on root: SCNNode) {
        if root.childNode(withName: "htBORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBORBase(on root: SCNNode) {
        if root.childNode(withName: "htBORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBORShadow(on root: SCNNode) {
        if root.childNode(withName: "htBORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBORShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollerPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
