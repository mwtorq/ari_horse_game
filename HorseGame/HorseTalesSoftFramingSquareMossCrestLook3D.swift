import SceneKit
import UIKit

/// Soft HT SoftFramingSquareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFramingSquareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYXBlooms(on: root)
        addCYXStems(on: root)
        addCYXLeaves(on: root)
        addCYXBees(on: root)
        addCYXDew(on: root)
        addCYXGrass(on: root)
        addCYXButterfly(on: root)
        addCYXStone(on: root)
        addCYXSoil(on: root)
        addCYXCloth(on: root)
        addCYXBase(on: root)
        addCYXShadow(on: root)
        polishSoftFramingSquareMossCrestMaterials(on: root)
    }

    private static func addCYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFramingSquareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYXStems(on root: SCNNode) {
        if root.childNode(withName: "htCYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFramingSquareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFramingSquareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYXBees(on root: SCNNode) {
        if root.childNode(withName: "htCYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFramingSquareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYXDew(on root: SCNNode) {
        if root.childNode(withName: "htCYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFramingSquareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFramingSquareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFramingSquareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYXStone(on root: SCNNode) {
        if root.childNode(withName: "htCYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFramingSquareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFramingSquareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFramingSquareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYXBase(on root: SCNNode) {
        if root.childNode(withName: "htCYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFramingSquareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFramingSquareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFramingSquareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
