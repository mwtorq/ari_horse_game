import SceneKit
import UIKit

/// Soft HT SoftLidSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAJBlooms(on: root)
        addKAJStems(on: root)
        addKAJLeaves(on: root)
        addKAJBees(on: root)
        addKAJDew(on: root)
        addKAJGrass(on: root)
        addKAJButterfly(on: root)
        addKAJStone(on: root)
        addKAJSoil(on: root)
        addKAJCloth(on: root)
        addKAJBase(on: root)
        addKAJShadow(on: root)
        polishSoftLidSignBarnMossCrestMaterials(on: root)
    }

    private static func addKAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAJStems(on root: SCNNode) {
        if root.childNode(withName: "htKAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAJBees(on root: SCNNode) {
        if root.childNode(withName: "htKAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAJDew(on root: SCNNode) {
        if root.childNode(withName: "htKAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAJStone(on root: SCNNode) {
        if root.childNode(withName: "htKAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAJBase(on root: SCNNode) {
        if root.childNode(withName: "htKAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLidSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
