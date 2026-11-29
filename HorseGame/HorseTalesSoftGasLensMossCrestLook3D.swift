import SceneKit
import UIKit

/// Soft HT SoftGasLensMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGasLensMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIXBlooms(on: root)
        addEIXStems(on: root)
        addEIXLeaves(on: root)
        addEIXBees(on: root)
        addEIXDew(on: root)
        addEIXGrass(on: root)
        addEIXButterfly(on: root)
        addEIXStone(on: root)
        addEIXSoil(on: root)
        addEIXCloth(on: root)
        addEIXBase(on: root)
        addEIXShadow(on: root)
        polishSoftGasLensMossCrestMaterials(on: root)
    }

    private static func addEIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGasLensMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIXStems(on root: SCNNode) {
        if root.childNode(withName: "htEIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGasLensMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGasLensMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIXBees(on root: SCNNode) {
        if root.childNode(withName: "htEIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGasLensMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIXDew(on root: SCNNode) {
        if root.childNode(withName: "htEIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGasLensMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGasLensMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGasLensMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIXStone(on root: SCNNode) {
        if root.childNode(withName: "htEIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGasLensMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGasLensMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGasLensMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIXBase(on root: SCNNode) {
        if root.childNode(withName: "htEIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGasLensMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGasLensMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGasLensMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
