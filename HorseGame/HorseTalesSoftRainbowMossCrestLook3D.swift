import SceneKit
import UIKit

/// Soft HT SoftRainbowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainbowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAoyBlooms(on: root)
        addAoyStems(on: root)
        addAoyLeaves(on: root)
        addAoyBees(on: root)
        addAoyDew(on: root)
        addAoyGrass(on: root)
        addAoyButterfly(on: root)
        addAoyStone(on: root)
        addAoySoil(on: root)
        addAoyCloth(on: root)
        addAoyBase(on: root)
        addAoyShadow(on: root)
        polishSoftRainbowMossCrestMaterials(on: root)
    }

    private static func addAoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainbowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAoyStems(on root: SCNNode) {
        if root.childNode(withName: "htAoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainbowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainbowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAoyBees(on root: SCNNode) {
        if root.childNode(withName: "htAoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainbowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAoyDew(on root: SCNNode) {
        if root.childNode(withName: "htAoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainbowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htAoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainbowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainbowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAoyStone(on root: SCNNode) {
        if root.childNode(withName: "htAoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainbowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAoySoil(on root: SCNNode) {
        if root.childNode(withName: "htAoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainbowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htAoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainbowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAoyBase(on root: SCNNode) {
        if root.childNode(withName: "htAoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainbowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htAoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAoyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainbowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainbowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
