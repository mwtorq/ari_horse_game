import SceneKit
import UIKit

/// Soft HT SoftOysterMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOysterMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOysBlooms(on: root)
        addOysStems(on: root)
        addOysLeaves(on: root)
        addOysBees(on: root)
        addOysDew(on: root)
        addOysGrass(on: root)
        addOysButterfly(on: root)
        addOysStone(on: root)
        addOysSoil(on: root)
        addOysCloth(on: root)
        addOysBase(on: root)
        addOysShadow(on: root)
        polishSoftOysterMushroomCrestMaterials(on: root)
    }

    private static func addOysBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOysBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOysterMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOysStems(on root: SCNNode) {
        if root.childNode(withName: "htOysStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOysterMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOysLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOysLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOysterMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOysBees(on root: SCNNode) {
        if root.childNode(withName: "htOysBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOysterMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOysDew(on root: SCNNode) {
        if root.childNode(withName: "htOysDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOysterMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOysGrass(on root: SCNNode) {
        if root.childNode(withName: "htOysGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOysterMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOysButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOysButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOysterMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOysStone(on root: SCNNode) {
        if root.childNode(withName: "htOysStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOysterMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOysSoil(on root: SCNNode) {
        if root.childNode(withName: "htOysSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOysterMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOysCloth(on root: SCNNode) {
        if root.childNode(withName: "htOysCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOysterMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOysBase(on root: SCNNode) {
        if root.childNode(withName: "htOysBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOysterMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOysShadow(on root: SCNNode) {
        if root.childNode(withName: "htOysShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOysShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOysterMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOysterMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
