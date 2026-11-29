import SceneKit
import UIKit

/// Soft HT SoftHelmetChinPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetChinPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDJBlooms(on: root)
        addIDJStems(on: root)
        addIDJLeaves(on: root)
        addIDJBees(on: root)
        addIDJDew(on: root)
        addIDJGrass(on: root)
        addIDJButterfly(on: root)
        addIDJStone(on: root)
        addIDJSoil(on: root)
        addIDJCloth(on: root)
        addIDJBase(on: root)
        addIDJShadow(on: root)
        polishSoftHelmetChinPadMossCrestMaterials(on: root)
    }

    private static func addIDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetChinPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDJStems(on root: SCNNode) {
        if root.childNode(withName: "htIDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetChinPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetChinPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDJBees(on root: SCNNode) {
        if root.childNode(withName: "htIDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetChinPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDJDew(on root: SCNNode) {
        if root.childNode(withName: "htIDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetChinPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetChinPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetChinPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDJStone(on root: SCNNode) {
        if root.childNode(withName: "htIDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetChinPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetChinPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetChinPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDJBase(on root: SCNNode) {
        if root.childNode(withName: "htIDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetChinPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetChinPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetChinPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
