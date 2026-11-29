import SceneKit
import UIKit

/// Soft HT SoftChippingPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChippingPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKIBlooms(on: root)
        addEKIStems(on: root)
        addEKILeaves(on: root)
        addEKIBees(on: root)
        addEKIDew(on: root)
        addEKIGrass(on: root)
        addEKIButterfly(on: root)
        addEKIStone(on: root)
        addEKISoil(on: root)
        addEKICloth(on: root)
        addEKIBase(on: root)
        addEKIShadow(on: root)
        polishSoftChippingPliersMossCrestMaterials(on: root)
    }

    private static func addEKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChippingPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKIStems(on root: SCNNode) {
        if root.childNode(withName: "htEKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChippingPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChippingPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKIBees(on root: SCNNode) {
        if root.childNode(withName: "htEKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChippingPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKIDew(on root: SCNNode) {
        if root.childNode(withName: "htEKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChippingPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChippingPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChippingPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKIStone(on root: SCNNode) {
        if root.childNode(withName: "htEKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChippingPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKISoil(on root: SCNNode) {
        if root.childNode(withName: "htEKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChippingPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKICloth(on root: SCNNode) {
        if root.childNode(withName: "htEKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChippingPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKIBase(on root: SCNNode) {
        if root.childNode(withName: "htEKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChippingPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChippingPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChippingPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
