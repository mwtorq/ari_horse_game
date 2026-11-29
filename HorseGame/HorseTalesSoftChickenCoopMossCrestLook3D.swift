import SceneKit
import UIKit

/// Soft HT SoftChickenCoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickenCoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARZBlooms(on: root)
        addARZStems(on: root)
        addARZLeaves(on: root)
        addARZBees(on: root)
        addARZDew(on: root)
        addARZGrass(on: root)
        addARZButterfly(on: root)
        addARZStone(on: root)
        addARZSoil(on: root)
        addARZCloth(on: root)
        addARZBase(on: root)
        addARZShadow(on: root)
        polishSoftChickenCoopMossCrestMaterials(on: root)
    }

    private static func addARZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickenCoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARZStems(on root: SCNNode) {
        if root.childNode(withName: "htARZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickenCoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickenCoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARZBees(on root: SCNNode) {
        if root.childNode(withName: "htARZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickenCoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARZDew(on root: SCNNode) {
        if root.childNode(withName: "htARZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickenCoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARZGrass(on root: SCNNode) {
        if root.childNode(withName: "htARZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickenCoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickenCoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARZStone(on root: SCNNode) {
        if root.childNode(withName: "htARZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickenCoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARZSoil(on root: SCNNode) {
        if root.childNode(withName: "htARZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenCoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARZCloth(on root: SCNNode) {
        if root.childNode(withName: "htARZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenCoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARZBase(on root: SCNNode) {
        if root.childNode(withName: "htARZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenCoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARZShadow(on root: SCNNode) {
        if root.childNode(withName: "htARZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenCoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickenCoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
