import SceneKit
import UIKit

/// Soft HT SoftRimPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFNBlooms(on: root)
        addCFNStems(on: root)
        addCFNLeaves(on: root)
        addCFNBees(on: root)
        addCFNDew(on: root)
        addCFNGrass(on: root)
        addCFNButterfly(on: root)
        addCFNStone(on: root)
        addCFNSoil(on: root)
        addCFNCloth(on: root)
        addCFNBase(on: root)
        addCFNShadow(on: root)
        polishSoftRimPadMossCrestMaterials(on: root)
    }

    private static func addCFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFNStems(on root: SCNNode) {
        if root.childNode(withName: "htCFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFNBees(on root: SCNNode) {
        if root.childNode(withName: "htCFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFNDew(on root: SCNNode) {
        if root.childNode(withName: "htCFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFNStone(on root: SCNNode) {
        if root.childNode(withName: "htCFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFNBase(on root: SCNNode) {
        if root.childNode(withName: "htCFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRimPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
