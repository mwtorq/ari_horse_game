import SceneKit
import UIKit

/// Soft HT SoftGuillemotNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuillemotNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLXBlooms(on: root)
        addBLXStems(on: root)
        addBLXLeaves(on: root)
        addBLXBees(on: root)
        addBLXDew(on: root)
        addBLXGrass(on: root)
        addBLXButterfly(on: root)
        addBLXStone(on: root)
        addBLXSoil(on: root)
        addBLXCloth(on: root)
        addBLXBase(on: root)
        addBLXShadow(on: root)
        polishSoftGuillemotNestMossCrestMaterials(on: root)
    }

    private static func addBLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuillemotNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLXStems(on root: SCNNode) {
        if root.childNode(withName: "htBLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuillemotNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuillemotNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLXBees(on root: SCNNode) {
        if root.childNode(withName: "htBLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuillemotNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLXDew(on root: SCNNode) {
        if root.childNode(withName: "htBLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuillemotNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuillemotNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuillemotNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLXStone(on root: SCNNode) {
        if root.childNode(withName: "htBLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuillemotNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuillemotNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuillemotNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLXBase(on root: SCNNode) {
        if root.childNode(withName: "htBLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuillemotNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuillemotNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuillemotNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
