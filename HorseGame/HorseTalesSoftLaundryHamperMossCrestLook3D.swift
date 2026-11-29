import SceneKit
import UIKit

/// Soft HT SoftLaundryHamperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaundryHamperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZHBlooms(on: root)
        addDZHStems(on: root)
        addDZHLeaves(on: root)
        addDZHBees(on: root)
        addDZHDew(on: root)
        addDZHGrass(on: root)
        addDZHButterfly(on: root)
        addDZHStone(on: root)
        addDZHSoil(on: root)
        addDZHCloth(on: root)
        addDZHBase(on: root)
        addDZHShadow(on: root)
        polishSoftLaundryHamperMossCrestMaterials(on: root)
    }

    private static func addDZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaundryHamperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZHStems(on root: SCNNode) {
        if root.childNode(withName: "htDZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaundryHamperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaundryHamperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZHBees(on root: SCNNode) {
        if root.childNode(withName: "htDZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaundryHamperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZHDew(on root: SCNNode) {
        if root.childNode(withName: "htDZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaundryHamperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaundryHamperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaundryHamperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZHStone(on root: SCNNode) {
        if root.childNode(withName: "htDZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaundryHamperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaundryHamperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaundryHamperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZHBase(on root: SCNNode) {
        if root.childNode(withName: "htDZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaundryHamperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaundryHamperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaundryHamperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
