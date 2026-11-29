import SceneKit
import UIKit

/// Soft HT SoftStallKitSaltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitSaltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJJBlooms(on: root)
        addHJJStems(on: root)
        addHJJLeaves(on: root)
        addHJJBees(on: root)
        addHJJDew(on: root)
        addHJJGrass(on: root)
        addHJJButterfly(on: root)
        addHJJStone(on: root)
        addHJJSoil(on: root)
        addHJJCloth(on: root)
        addHJJBase(on: root)
        addHJJShadow(on: root)
        polishSoftStallKitSaltMossCrestMaterials(on: root)
    }

    private static func addHJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitSaltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJJStems(on root: SCNNode) {
        if root.childNode(withName: "htHJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitSaltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitSaltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJJBees(on root: SCNNode) {
        if root.childNode(withName: "htHJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitSaltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJJDew(on root: SCNNode) {
        if root.childNode(withName: "htHJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitSaltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitSaltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitSaltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJJStone(on root: SCNNode) {
        if root.childNode(withName: "htHJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitSaltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitSaltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitSaltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJJBase(on root: SCNNode) {
        if root.childNode(withName: "htHJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitSaltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitSaltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitSaltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
