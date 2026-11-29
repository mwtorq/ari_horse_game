import SceneKit
import UIKit

/// Soft HT SoftBarrelMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarrelMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZHBlooms(on: root)
        addAZHStems(on: root)
        addAZHLeaves(on: root)
        addAZHBees(on: root)
        addAZHDew(on: root)
        addAZHGrass(on: root)
        addAZHButterfly(on: root)
        addAZHStone(on: root)
        addAZHSoil(on: root)
        addAZHCloth(on: root)
        addAZHBase(on: root)
        addAZHShadow(on: root)
        polishSoftBarrelMarkerMossCrestMaterials(on: root)
    }

    private static func addAZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarrelMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZHStems(on root: SCNNode) {
        if root.childNode(withName: "htAZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarrelMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarrelMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZHBees(on root: SCNNode) {
        if root.childNode(withName: "htAZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarrelMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZHDew(on root: SCNNode) {
        if root.childNode(withName: "htAZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarrelMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarrelMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarrelMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZHStone(on root: SCNNode) {
        if root.childNode(withName: "htAZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarrelMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarrelMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarrelMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZHBase(on root: SCNNode) {
        if root.childNode(withName: "htAZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarrelMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZHShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarrelMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarrelMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
