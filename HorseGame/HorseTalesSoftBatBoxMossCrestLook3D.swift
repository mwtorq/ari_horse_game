import SceneKit
import UIKit

/// Soft HT SoftBatBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGXBlooms(on: root)
        addBGXStems(on: root)
        addBGXLeaves(on: root)
        addBGXBees(on: root)
        addBGXDew(on: root)
        addBGXGrass(on: root)
        addBGXButterfly(on: root)
        addBGXStone(on: root)
        addBGXSoil(on: root)
        addBGXCloth(on: root)
        addBGXBase(on: root)
        addBGXShadow(on: root)
        polishSoftBatBoxMossCrestMaterials(on: root)
    }

    private static func addBGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGXStems(on root: SCNNode) {
        if root.childNode(withName: "htBGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGXBees(on root: SCNNode) {
        if root.childNode(withName: "htBGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGXDew(on root: SCNNode) {
        if root.childNode(withName: "htBGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGXStone(on root: SCNNode) {
        if root.childNode(withName: "htBGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGXBase(on root: SCNNode) {
        if root.childNode(withName: "htBGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBatBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
