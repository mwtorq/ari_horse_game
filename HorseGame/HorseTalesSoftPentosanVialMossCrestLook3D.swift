import SceneKit
import UIKit

/// Soft HT SoftPentosanVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPentosanVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEJBlooms(on: root)
        addFEJStems(on: root)
        addFEJLeaves(on: root)
        addFEJBees(on: root)
        addFEJDew(on: root)
        addFEJGrass(on: root)
        addFEJButterfly(on: root)
        addFEJStone(on: root)
        addFEJSoil(on: root)
        addFEJCloth(on: root)
        addFEJBase(on: root)
        addFEJShadow(on: root)
        polishSoftPentosanVialMossCrestMaterials(on: root)
    }

    private static func addFEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPentosanVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEJStems(on root: SCNNode) {
        if root.childNode(withName: "htFEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPentosanVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPentosanVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEJBees(on root: SCNNode) {
        if root.childNode(withName: "htFEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPentosanVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEJDew(on root: SCNNode) {
        if root.childNode(withName: "htFEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPentosanVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPentosanVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPentosanVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEJStone(on root: SCNNode) {
        if root.childNode(withName: "htFEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPentosanVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentosanVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentosanVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEJBase(on root: SCNNode) {
        if root.childNode(withName: "htFEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentosanVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentosanVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPentosanVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
