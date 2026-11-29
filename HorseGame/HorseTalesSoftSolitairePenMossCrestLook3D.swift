import SceneKit
import UIKit

/// Soft HT SoftSolitairePenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolitairePenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOJBlooms(on: root)
        addBOJStems(on: root)
        addBOJLeaves(on: root)
        addBOJBees(on: root)
        addBOJDew(on: root)
        addBOJGrass(on: root)
        addBOJButterfly(on: root)
        addBOJStone(on: root)
        addBOJSoil(on: root)
        addBOJCloth(on: root)
        addBOJBase(on: root)
        addBOJShadow(on: root)
        polishSoftSolitairePenMossCrestMaterials(on: root)
    }

    private static func addBOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolitairePenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOJStems(on root: SCNNode) {
        if root.childNode(withName: "htBOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolitairePenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolitairePenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOJBees(on root: SCNNode) {
        if root.childNode(withName: "htBOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolitairePenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOJDew(on root: SCNNode) {
        if root.childNode(withName: "htBOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolitairePenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolitairePenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolitairePenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOJStone(on root: SCNNode) {
        if root.childNode(withName: "htBOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolitairePenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolitairePenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolitairePenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOJBase(on root: SCNNode) {
        if root.childNode(withName: "htBOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolitairePenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSolitairePenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolitairePenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
