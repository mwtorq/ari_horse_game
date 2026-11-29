import SceneKit
import UIKit

/// Soft HT SoftFlySprayCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlySprayCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTEBlooms(on: root)
        addBTEStems(on: root)
        addBTELeaves(on: root)
        addBTEBees(on: root)
        addBTEDew(on: root)
        addBTEGrass(on: root)
        addBTEButterfly(on: root)
        addBTEStone(on: root)
        addBTESoil(on: root)
        addBTECloth(on: root)
        addBTEBase(on: root)
        addBTEShadow(on: root)
        polishSoftFlySprayCanMossCrestMaterials(on: root)
    }

    private static func addBTEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlySprayCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTEStems(on root: SCNNode) {
        if root.childNode(withName: "htBTEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlySprayCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlySprayCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTEBees(on root: SCNNode) {
        if root.childNode(withName: "htBTEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlySprayCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTEDew(on root: SCNNode) {
        if root.childNode(withName: "htBTEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlySprayCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlySprayCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlySprayCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTEStone(on root: SCNNode) {
        if root.childNode(withName: "htBTEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlySprayCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTESoil(on root: SCNNode) {
        if root.childNode(withName: "htBTESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlySprayCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTECloth(on root: SCNNode) {
        if root.childNode(withName: "htBTECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlySprayCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTEBase(on root: SCNNode) {
        if root.childNode(withName: "htBTEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlySprayCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlySprayCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlySprayCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
