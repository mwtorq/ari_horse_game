import SceneKit
import UIKit

/// Soft HT SoftRodFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJJBlooms(on: root)
        addKJJStems(on: root)
        addKJJLeaves(on: root)
        addKJJBees(on: root)
        addKJJDew(on: root)
        addKJJGrass(on: root)
        addKJJButterfly(on: root)
        addKJJStone(on: root)
        addKJJSoil(on: root)
        addKJJCloth(on: root)
        addKJJBase(on: root)
        addKJJShadow(on: root)
        polishSoftRodFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJJStems(on root: SCNNode) {
        if root.childNode(withName: "htKJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJJBees(on root: SCNNode) {
        if root.childNode(withName: "htKJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJJDew(on root: SCNNode) {
        if root.childNode(withName: "htKJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJJStone(on root: SCNNode) {
        if root.childNode(withName: "htKJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJJBase(on root: SCNNode) {
        if root.childNode(withName: "htKJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
