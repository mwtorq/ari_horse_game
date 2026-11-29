import SceneKit
import UIKit

/// Soft HT SoftMaltesePigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaltesePigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPXBlooms(on: root)
        addBPXStems(on: root)
        addBPXLeaves(on: root)
        addBPXBees(on: root)
        addBPXDew(on: root)
        addBPXGrass(on: root)
        addBPXButterfly(on: root)
        addBPXStone(on: root)
        addBPXSoil(on: root)
        addBPXCloth(on: root)
        addBPXBase(on: root)
        addBPXShadow(on: root)
        polishSoftMaltesePigeonMossCrestMaterials(on: root)
    }

    private static func addBPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaltesePigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPXStems(on root: SCNNode) {
        if root.childNode(withName: "htBPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaltesePigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaltesePigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPXBees(on root: SCNNode) {
        if root.childNode(withName: "htBPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaltesePigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPXDew(on root: SCNNode) {
        if root.childNode(withName: "htBPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaltesePigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaltesePigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaltesePigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPXStone(on root: SCNNode) {
        if root.childNode(withName: "htBPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaltesePigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaltesePigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaltesePigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPXBase(on root: SCNNode) {
        if root.childNode(withName: "htBPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaltesePigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaltesePigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaltesePigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
