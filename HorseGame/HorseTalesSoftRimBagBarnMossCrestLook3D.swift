import SceneKit
import UIKit

/// Soft HT SoftRimBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHJBlooms(on: root)
        addKHJStems(on: root)
        addKHJLeaves(on: root)
        addKHJBees(on: root)
        addKHJDew(on: root)
        addKHJGrass(on: root)
        addKHJButterfly(on: root)
        addKHJStone(on: root)
        addKHJSoil(on: root)
        addKHJCloth(on: root)
        addKHJBase(on: root)
        addKHJShadow(on: root)
        polishSoftRimBagBarnMossCrestMaterials(on: root)
    }

    private static func addKHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHJStems(on root: SCNNode) {
        if root.childNode(withName: "htKHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHJBees(on root: SCNNode) {
        if root.childNode(withName: "htKHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHJDew(on root: SCNNode) {
        if root.childNode(withName: "htKHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHJStone(on root: SCNNode) {
        if root.childNode(withName: "htKHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHJBase(on root: SCNNode) {
        if root.childNode(withName: "htKHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRimBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
