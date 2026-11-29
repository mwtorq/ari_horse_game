import SceneKit
import UIKit

/// Soft HT SoftSaddleSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPXBlooms(on: root)
        addHPXStems(on: root)
        addHPXLeaves(on: root)
        addHPXBees(on: root)
        addHPXDew(on: root)
        addHPXGrass(on: root)
        addHPXButterfly(on: root)
        addHPXStone(on: root)
        addHPXSoil(on: root)
        addHPXCloth(on: root)
        addHPXBase(on: root)
        addHPXShadow(on: root)
        polishSoftSaddleSignMossCrestMaterials(on: root)
    }

    private static func addHPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPXStems(on root: SCNNode) {
        if root.childNode(withName: "htHPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPXBees(on root: SCNNode) {
        if root.childNode(withName: "htHPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPXDew(on root: SCNNode) {
        if root.childNode(withName: "htHPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPXStone(on root: SCNNode) {
        if root.childNode(withName: "htHPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPXBase(on root: SCNNode) {
        if root.childNode(withName: "htHPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSaddleSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
