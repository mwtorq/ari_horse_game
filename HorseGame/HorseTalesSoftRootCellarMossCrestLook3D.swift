import SceneKit
import UIKit

/// Soft HT SoftRootCellarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRootCellarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARHBlooms(on: root)
        addARHStems(on: root)
        addARHLeaves(on: root)
        addARHBees(on: root)
        addARHDew(on: root)
        addARHGrass(on: root)
        addARHButterfly(on: root)
        addARHStone(on: root)
        addARHSoil(on: root)
        addARHCloth(on: root)
        addARHBase(on: root)
        addARHShadow(on: root)
        polishSoftRootCellarMossCrestMaterials(on: root)
    }

    private static func addARHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRootCellarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARHStems(on root: SCNNode) {
        if root.childNode(withName: "htARHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRootCellarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRootCellarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARHBees(on root: SCNNode) {
        if root.childNode(withName: "htARHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRootCellarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARHDew(on root: SCNNode) {
        if root.childNode(withName: "htARHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRootCellarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARHGrass(on root: SCNNode) {
        if root.childNode(withName: "htARHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRootCellarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRootCellarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARHStone(on root: SCNNode) {
        if root.childNode(withName: "htARHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRootCellarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARHSoil(on root: SCNNode) {
        if root.childNode(withName: "htARHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRootCellarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARHCloth(on root: SCNNode) {
        if root.childNode(withName: "htARHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRootCellarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARHBase(on root: SCNNode) {
        if root.childNode(withName: "htARHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRootCellarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARHShadow(on root: SCNNode) {
        if root.childNode(withName: "htARHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRootCellarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRootCellarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
