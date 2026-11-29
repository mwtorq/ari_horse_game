import SceneKit
import UIKit

/// Soft HT SoftBungeeReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBungeeReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVQBlooms(on: root)
        addBVQStems(on: root)
        addBVQLeaves(on: root)
        addBVQBees(on: root)
        addBVQDew(on: root)
        addBVQGrass(on: root)
        addBVQButterfly(on: root)
        addBVQStone(on: root)
        addBVQSoil(on: root)
        addBVQCloth(on: root)
        addBVQBase(on: root)
        addBVQShadow(on: root)
        polishSoftBungeeReinMossCrestMaterials(on: root)
    }

    private static func addBVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBungeeReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVQStems(on root: SCNNode) {
        if root.childNode(withName: "htBVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBungeeReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBungeeReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVQBees(on root: SCNNode) {
        if root.childNode(withName: "htBVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBungeeReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVQDew(on root: SCNNode) {
        if root.childNode(withName: "htBVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBungeeReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBungeeReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBungeeReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVQStone(on root: SCNNode) {
        if root.childNode(withName: "htBVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBungeeReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBungeeReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBungeeReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVQBase(on root: SCNNode) {
        if root.childNode(withName: "htBVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBungeeReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBungeeReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBungeeReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
