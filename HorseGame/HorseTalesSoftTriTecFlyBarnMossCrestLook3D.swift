import SceneKit
import UIKit

/// Soft HT SoftTriTecFlyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriTecFlyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGJBlooms(on: root)
        addFGJStems(on: root)
        addFGJLeaves(on: root)
        addFGJBees(on: root)
        addFGJDew(on: root)
        addFGJGrass(on: root)
        addFGJButterfly(on: root)
        addFGJStone(on: root)
        addFGJSoil(on: root)
        addFGJCloth(on: root)
        addFGJBase(on: root)
        addFGJShadow(on: root)
        polishSoftTriTecFlyBarnMossCrestMaterials(on: root)
    }

    private static func addFGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriTecFlyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGJStems(on root: SCNNode) {
        if root.childNode(withName: "htFGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriTecFlyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriTecFlyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGJBees(on root: SCNNode) {
        if root.childNode(withName: "htFGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriTecFlyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGJDew(on root: SCNNode) {
        if root.childNode(withName: "htFGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriTecFlyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriTecFlyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriTecFlyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGJStone(on root: SCNNode) {
        if root.childNode(withName: "htFGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriTecFlyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriTecFlyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriTecFlyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGJBase(on root: SCNNode) {
        if root.childNode(withName: "htFGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriTecFlyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTriTecFlyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriTecFlyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
