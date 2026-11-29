import SceneKit
import UIKit

/// Soft HT SoftHideGlueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHideGlueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFTBlooms(on: root)
        addDFTStems(on: root)
        addDFTLeaves(on: root)
        addDFTBees(on: root)
        addDFTDew(on: root)
        addDFTGrass(on: root)
        addDFTButterfly(on: root)
        addDFTStone(on: root)
        addDFTSoil(on: root)
        addDFTCloth(on: root)
        addDFTBase(on: root)
        addDFTShadow(on: root)
        polishSoftHideGlueMossCrestMaterials(on: root)
    }

    private static func addDFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHideGlueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFTStems(on root: SCNNode) {
        if root.childNode(withName: "htDFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHideGlueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHideGlueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFTBees(on root: SCNNode) {
        if root.childNode(withName: "htDFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHideGlueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFTDew(on root: SCNNode) {
        if root.childNode(withName: "htDFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHideGlueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHideGlueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHideGlueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFTStone(on root: SCNNode) {
        if root.childNode(withName: "htDFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHideGlueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHideGlueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHideGlueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFTBase(on root: SCNNode) {
        if root.childNode(withName: "htDFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHideGlueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHideGlueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHideGlueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
