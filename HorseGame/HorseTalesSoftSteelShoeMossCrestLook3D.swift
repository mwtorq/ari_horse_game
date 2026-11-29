import SceneKit
import UIKit

/// Soft HT SoftSteelShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteelShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFXBlooms(on: root)
        addCFXStems(on: root)
        addCFXLeaves(on: root)
        addCFXBees(on: root)
        addCFXDew(on: root)
        addCFXGrass(on: root)
        addCFXButterfly(on: root)
        addCFXStone(on: root)
        addCFXSoil(on: root)
        addCFXCloth(on: root)
        addCFXBase(on: root)
        addCFXShadow(on: root)
        polishSoftSteelShoeMossCrestMaterials(on: root)
    }

    private static func addCFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteelShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFXStems(on root: SCNNode) {
        if root.childNode(withName: "htCFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteelShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteelShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFXBees(on root: SCNNode) {
        if root.childNode(withName: "htCFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteelShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFXDew(on root: SCNNode) {
        if root.childNode(withName: "htCFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteelShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteelShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteelShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFXStone(on root: SCNNode) {
        if root.childNode(withName: "htCFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteelShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteelShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteelShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFXBase(on root: SCNNode) {
        if root.childNode(withName: "htCFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteelShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSteelShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteelShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
