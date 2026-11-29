import SceneKit
import UIKit

/// Soft HT SoftFlashBeaconMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlashBeaconMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBIBlooms(on: root)
        addEBIStems(on: root)
        addEBILeaves(on: root)
        addEBIBees(on: root)
        addEBIDew(on: root)
        addEBIGrass(on: root)
        addEBIButterfly(on: root)
        addEBIStone(on: root)
        addEBISoil(on: root)
        addEBICloth(on: root)
        addEBIBase(on: root)
        addEBIShadow(on: root)
        polishSoftFlashBeaconMossCrestMaterials(on: root)
    }

    private static func addEBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlashBeaconMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBIStems(on root: SCNNode) {
        if root.childNode(withName: "htEBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlashBeaconMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlashBeaconMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBIBees(on root: SCNNode) {
        if root.childNode(withName: "htEBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlashBeaconMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBIDew(on root: SCNNode) {
        if root.childNode(withName: "htEBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlashBeaconMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlashBeaconMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlashBeaconMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBIStone(on root: SCNNode) {
        if root.childNode(withName: "htEBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlashBeaconMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBISoil(on root: SCNNode) {
        if root.childNode(withName: "htEBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashBeaconMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBICloth(on root: SCNNode) {
        if root.childNode(withName: "htEBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashBeaconMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBIBase(on root: SCNNode) {
        if root.childNode(withName: "htEBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashBeaconMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlashBeaconMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlashBeaconMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
