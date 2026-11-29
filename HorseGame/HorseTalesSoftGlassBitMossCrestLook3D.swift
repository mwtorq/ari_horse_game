import SceneKit
import UIKit

/// Soft HT SoftGlassBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlassBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDXBlooms(on: root)
        addDDXStems(on: root)
        addDDXLeaves(on: root)
        addDDXBees(on: root)
        addDDXDew(on: root)
        addDDXGrass(on: root)
        addDDXButterfly(on: root)
        addDDXStone(on: root)
        addDDXSoil(on: root)
        addDDXCloth(on: root)
        addDDXBase(on: root)
        addDDXShadow(on: root)
        polishSoftGlassBitMossCrestMaterials(on: root)
    }

    private static func addDDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlassBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDXStems(on root: SCNNode) {
        if root.childNode(withName: "htDDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlassBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlassBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDXBees(on root: SCNNode) {
        if root.childNode(withName: "htDDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlassBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDXDew(on root: SCNNode) {
        if root.childNode(withName: "htDDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlassBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlassBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlassBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDXStone(on root: SCNNode) {
        if root.childNode(withName: "htDDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlassBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlassBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlassBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDXBase(on root: SCNNode) {
        if root.childNode(withName: "htDDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlassBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGlassBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlassBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
