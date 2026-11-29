import SceneKit
import UIKit

/// Soft HT SoftBayLeafMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBayLeafMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZekBlooms(on: root)
        addZekStems(on: root)
        addZekLeaves(on: root)
        addZekBees(on: root)
        addZekDew(on: root)
        addZekGrass(on: root)
        addZekButterfly(on: root)
        addZekStone(on: root)
        addZekSoil(on: root)
        addZekCloth(on: root)
        addZekBase(on: root)
        addZekShadow(on: root)
        polishSoftBayLeafMossCrestMaterials(on: root)
    }

    private static func addZekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBayLeafMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZekStems(on root: SCNNode) {
        if root.childNode(withName: "htZekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBayLeafMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBayLeafMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZekBees(on root: SCNNode) {
        if root.childNode(withName: "htZekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBayLeafMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZekDew(on root: SCNNode) {
        if root.childNode(withName: "htZekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBayLeafMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZekGrass(on root: SCNNode) {
        if root.childNode(withName: "htZekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBayLeafMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBayLeafMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZekStone(on root: SCNNode) {
        if root.childNode(withName: "htZekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBayLeafMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZekSoil(on root: SCNNode) {
        if root.childNode(withName: "htZekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBayLeafMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZekCloth(on root: SCNNode) {
        if root.childNode(withName: "htZekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBayLeafMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZekBase(on root: SCNNode) {
        if root.childNode(withName: "htZekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBayLeafMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZekShadow(on root: SCNNode) {
        if root.childNode(withName: "htZekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZekShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBayLeafMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBayLeafMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
