import SceneKit
import UIKit

/// Soft HT SoftPastureTapeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureTapeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZHBlooms(on: root)
        addGZHStems(on: root)
        addGZHLeaves(on: root)
        addGZHBees(on: root)
        addGZHDew(on: root)
        addGZHGrass(on: root)
        addGZHButterfly(on: root)
        addGZHStone(on: root)
        addGZHSoil(on: root)
        addGZHCloth(on: root)
        addGZHBase(on: root)
        addGZHShadow(on: root)
        polishSoftPastureTapeBarnMossCrestMaterials(on: root)
    }

    private static func addGZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureTapeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZHStems(on root: SCNNode) {
        if root.childNode(withName: "htGZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureTapeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureTapeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZHBees(on root: SCNNode) {
        if root.childNode(withName: "htGZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureTapeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZHDew(on root: SCNNode) {
        if root.childNode(withName: "htGZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureTapeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureTapeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureTapeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZHStone(on root: SCNNode) {
        if root.childNode(withName: "htGZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureTapeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureTapeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureTapeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZHBase(on root: SCNNode) {
        if root.childNode(withName: "htGZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureTapeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPastureTapeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureTapeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
