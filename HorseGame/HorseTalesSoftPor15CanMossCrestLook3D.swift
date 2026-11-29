import SceneKit
import UIKit

/// Soft HT SoftPor15CanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPor15CanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQYBlooms(on: root)
        addEQYStems(on: root)
        addEQYLeaves(on: root)
        addEQYBees(on: root)
        addEQYDew(on: root)
        addEQYGrass(on: root)
        addEQYButterfly(on: root)
        addEQYStone(on: root)
        addEQYSoil(on: root)
        addEQYCloth(on: root)
        addEQYBase(on: root)
        addEQYShadow(on: root)
        polishSoftPor15CanMossCrestMaterials(on: root)
    }

    private static func addEQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPor15CanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQYStems(on root: SCNNode) {
        if root.childNode(withName: "htEQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPor15CanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPor15CanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQYBees(on root: SCNNode) {
        if root.childNode(withName: "htEQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPor15CanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQYDew(on root: SCNNode) {
        if root.childNode(withName: "htEQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPor15CanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPor15CanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPor15CanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQYStone(on root: SCNNode) {
        if root.childNode(withName: "htEQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPor15CanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPor15CanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPor15CanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQYBase(on root: SCNNode) {
        if root.childNode(withName: "htEQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPor15CanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPor15CanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPor15CanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
