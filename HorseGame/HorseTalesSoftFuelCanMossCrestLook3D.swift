import SceneKit
import UIKit

/// Soft HT SoftFuelCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuelCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECABlooms(on: root)
        addECAStems(on: root)
        addECALeaves(on: root)
        addECABees(on: root)
        addECADew(on: root)
        addECAGrass(on: root)
        addECAButterfly(on: root)
        addECAStone(on: root)
        addECASoil(on: root)
        addECACloth(on: root)
        addECABase(on: root)
        addECAShadow(on: root)
        polishSoftFuelCanMossCrestMaterials(on: root)
    }

    private static func addECABlooms(on root: SCNNode) {
        if root.childNode(withName: "htECABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuelCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECAStems(on root: SCNNode) {
        if root.childNode(withName: "htECAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuelCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECALeaves(on root: SCNNode) {
        if root.childNode(withName: "htECALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuelCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECABees(on root: SCNNode) {
        if root.childNode(withName: "htECABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuelCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECADew(on root: SCNNode) {
        if root.childNode(withName: "htECADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuelCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECAGrass(on root: SCNNode) {
        if root.childNode(withName: "htECAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuelCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuelCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECAStone(on root: SCNNode) {
        if root.childNode(withName: "htECAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuelCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECASoil(on root: SCNNode) {
        if root.childNode(withName: "htECASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFuelCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECACloth(on root: SCNNode) {
        if root.childNode(withName: "htECACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFuelCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECABase(on root: SCNNode) {
        if root.childNode(withName: "htECABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFuelCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECAShadow(on root: SCNNode) {
        if root.childNode(withName: "htECAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFuelCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuelCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
