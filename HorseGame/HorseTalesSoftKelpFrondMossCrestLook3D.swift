import SceneKit
import UIKit

/// Soft HT SoftKelpFrondMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKelpFrondMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWekBlooms(on: root)
        addWekStems(on: root)
        addWekLeaves(on: root)
        addWekBees(on: root)
        addWekDew(on: root)
        addWekGrass(on: root)
        addWekButterfly(on: root)
        addWekStone(on: root)
        addWekSoil(on: root)
        addWekCloth(on: root)
        addWekBase(on: root)
        addWekShadow(on: root)
        polishSoftKelpFrondMossCrestMaterials(on: root)
    }

    private static func addWekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softKelpFrondMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWekStems(on root: SCNNode) {
        if root.childNode(withName: "htWekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softKelpFrondMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softKelpFrondMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWekBees(on root: SCNNode) {
        if root.childNode(withName: "htWekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softKelpFrondMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWekDew(on root: SCNNode) {
        if root.childNode(withName: "htWekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softKelpFrondMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWekGrass(on root: SCNNode) {
        if root.childNode(withName: "htWekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softKelpFrondMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softKelpFrondMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWekStone(on root: SCNNode) {
        if root.childNode(withName: "htWekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softKelpFrondMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWekSoil(on root: SCNNode) {
        if root.childNode(withName: "htWekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKelpFrondMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWekCloth(on root: SCNNode) {
        if root.childNode(withName: "htWekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKelpFrondMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWekBase(on root: SCNNode) {
        if root.childNode(withName: "htWekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKelpFrondMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWekShadow(on root: SCNNode) {
        if root.childNode(withName: "htWekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWekShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKelpFrondMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKelpFrondMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
