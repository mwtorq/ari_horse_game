import SceneKit
import UIKit

/// Soft HT SoftScotchCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScotchCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYJBlooms(on: root)
        addBYJStems(on: root)
        addBYJLeaves(on: root)
        addBYJBees(on: root)
        addBYJDew(on: root)
        addBYJGrass(on: root)
        addBYJButterfly(on: root)
        addBYJStone(on: root)
        addBYJSoil(on: root)
        addBYJCloth(on: root)
        addBYJBase(on: root)
        addBYJShadow(on: root)
        polishSoftScotchCollarMossCrestMaterials(on: root)
    }

    private static func addBYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScotchCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYJStems(on root: SCNNode) {
        if root.childNode(withName: "htBYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScotchCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScotchCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYJBees(on root: SCNNode) {
        if root.childNode(withName: "htBYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScotchCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYJDew(on root: SCNNode) {
        if root.childNode(withName: "htBYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScotchCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScotchCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScotchCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYJStone(on root: SCNNode) {
        if root.childNode(withName: "htBYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScotchCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYJBase(on root: SCNNode) {
        if root.childNode(withName: "htBYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScotchCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScotchCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
