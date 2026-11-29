import SceneKit
import UIKit

/// Soft HT SoftCrossTieHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDSBlooms(on: root)
        addHDSStems(on: root)
        addHDSLeaves(on: root)
        addHDSBees(on: root)
        addHDSDew(on: root)
        addHDSGrass(on: root)
        addHDSButterfly(on: root)
        addHDSStone(on: root)
        addHDSSoil(on: root)
        addHDSCloth(on: root)
        addHDSBase(on: root)
        addHDSShadow(on: root)
        polishSoftCrossTieHalterMossCrestMaterials(on: root)
    }

    private static func addHDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDSStems(on root: SCNNode) {
        if root.childNode(withName: "htHDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDSBees(on root: SCNNode) {
        if root.childNode(withName: "htHDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDSDew(on root: SCNNode) {
        if root.childNode(withName: "htHDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDSStone(on root: SCNNode) {
        if root.childNode(withName: "htHDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTieHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTieHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDSBase(on root: SCNNode) {
        if root.childNode(withName: "htHDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTieHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrossTieHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
