import SceneKit
import UIKit

/// Soft HT SoftHelmetWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDPBlooms(on: root)
        addIDPStems(on: root)
        addIDPLeaves(on: root)
        addIDPBees(on: root)
        addIDPDew(on: root)
        addIDPGrass(on: root)
        addIDPButterfly(on: root)
        addIDPStone(on: root)
        addIDPSoil(on: root)
        addIDPCloth(on: root)
        addIDPBase(on: root)
        addIDPShadow(on: root)
        polishSoftHelmetWashBarnMossCrestMaterials(on: root)
    }

    private static func addIDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDPStems(on root: SCNNode) {
        if root.childNode(withName: "htIDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDPBees(on root: SCNNode) {
        if root.childNode(withName: "htIDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDPDew(on root: SCNNode) {
        if root.childNode(withName: "htIDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDPStone(on root: SCNNode) {
        if root.childNode(withName: "htIDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDPBase(on root: SCNNode) {
        if root.childNode(withName: "htIDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHelmetWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
