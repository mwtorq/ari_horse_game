import SceneKit
import UIKit

/// Soft HT SoftBridleThroatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleThroatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNXBlooms(on: root)
        addHNXStems(on: root)
        addHNXLeaves(on: root)
        addHNXBees(on: root)
        addHNXDew(on: root)
        addHNXGrass(on: root)
        addHNXButterfly(on: root)
        addHNXStone(on: root)
        addHNXSoil(on: root)
        addHNXCloth(on: root)
        addHNXBase(on: root)
        addHNXShadow(on: root)
        polishSoftBridleThroatMossCrestMaterials(on: root)
    }

    private static func addHNXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleThroatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNXStems(on root: SCNNode) {
        if root.childNode(withName: "htHNXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleThroatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleThroatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNXBees(on root: SCNNode) {
        if root.childNode(withName: "htHNXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleThroatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNXDew(on root: SCNNode) {
        if root.childNode(withName: "htHNXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleThroatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleThroatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleThroatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNXStone(on root: SCNNode) {
        if root.childNode(withName: "htHNXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleThroatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleThroatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleThroatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNXBase(on root: SCNNode) {
        if root.childNode(withName: "htHNXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleThroatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleThroatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleThroatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
