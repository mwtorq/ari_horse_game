import SceneKit
import UIKit

/// Soft HT SoftGrindingDiscMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrindingDiscMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJTBlooms(on: root)
        addDJTStems(on: root)
        addDJTLeaves(on: root)
        addDJTBees(on: root)
        addDJTDew(on: root)
        addDJTGrass(on: root)
        addDJTButterfly(on: root)
        addDJTStone(on: root)
        addDJTSoil(on: root)
        addDJTCloth(on: root)
        addDJTBase(on: root)
        addDJTShadow(on: root)
        polishSoftGrindingDiscMossCrestMaterials(on: root)
    }

    private static func addDJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrindingDiscMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJTStems(on root: SCNNode) {
        if root.childNode(withName: "htDJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrindingDiscMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrindingDiscMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJTBees(on root: SCNNode) {
        if root.childNode(withName: "htDJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrindingDiscMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJTDew(on root: SCNNode) {
        if root.childNode(withName: "htDJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrindingDiscMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrindingDiscMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrindingDiscMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJTStone(on root: SCNNode) {
        if root.childNode(withName: "htDJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrindingDiscMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrindingDiscMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrindingDiscMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJTBase(on root: SCNNode) {
        if root.childNode(withName: "htDJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrindingDiscMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrindingDiscMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrindingDiscMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
