import SceneKit
import UIKit

/// Soft HT SoftWEEVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWEEVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKTBlooms(on: root)
        addCKTStems(on: root)
        addCKTLeaves(on: root)
        addCKTBees(on: root)
        addCKTDew(on: root)
        addCKTGrass(on: root)
        addCKTButterfly(on: root)
        addCKTStone(on: root)
        addCKTSoil(on: root)
        addCKTCloth(on: root)
        addCKTBase(on: root)
        addCKTShadow(on: root)
        polishSoftWEEVacMossCrestMaterials(on: root)
    }

    private static func addCKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWEEVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKTStems(on root: SCNNode) {
        if root.childNode(withName: "htCKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWEEVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWEEVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKTBees(on root: SCNNode) {
        if root.childNode(withName: "htCKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWEEVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKTDew(on root: SCNNode) {
        if root.childNode(withName: "htCKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWEEVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWEEVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWEEVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKTStone(on root: SCNNode) {
        if root.childNode(withName: "htCKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWEEVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWEEVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWEEVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKTBase(on root: SCNNode) {
        if root.childNode(withName: "htCKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWEEVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWEEVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWEEVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
