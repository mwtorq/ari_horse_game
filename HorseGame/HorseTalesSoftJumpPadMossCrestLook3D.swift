import SceneKit
import UIKit

/// Soft HT SoftJumpPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCXBlooms(on: root)
        addBCXStems(on: root)
        addBCXLeaves(on: root)
        addBCXBees(on: root)
        addBCXDew(on: root)
        addBCXGrass(on: root)
        addBCXButterfly(on: root)
        addBCXStone(on: root)
        addBCXSoil(on: root)
        addBCXCloth(on: root)
        addBCXBase(on: root)
        addBCXShadow(on: root)
        polishSoftJumpPadMossCrestMaterials(on: root)
    }

    private static func addBCXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCXStems(on root: SCNNode) {
        if root.childNode(withName: "htBCXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCXBees(on root: SCNNode) {
        if root.childNode(withName: "htBCXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCXDew(on root: SCNNode) {
        if root.childNode(withName: "htBCXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCXStone(on root: SCNNode) {
        if root.childNode(withName: "htBCXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCXBase(on root: SCNNode) {
        if root.childNode(withName: "htBCXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
