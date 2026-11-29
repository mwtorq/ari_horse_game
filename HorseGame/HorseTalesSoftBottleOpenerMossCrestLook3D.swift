import SceneKit
import UIKit

/// Soft HT SoftBottleOpenerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBottleOpenerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVTBlooms(on: root)
        addDVTStems(on: root)
        addDVTLeaves(on: root)
        addDVTBees(on: root)
        addDVTDew(on: root)
        addDVTGrass(on: root)
        addDVTButterfly(on: root)
        addDVTStone(on: root)
        addDVTSoil(on: root)
        addDVTCloth(on: root)
        addDVTBase(on: root)
        addDVTShadow(on: root)
        polishSoftBottleOpenerMossCrestMaterials(on: root)
    }

    private static func addDVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBottleOpenerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVTStems(on root: SCNNode) {
        if root.childNode(withName: "htDVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBottleOpenerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBottleOpenerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVTBees(on root: SCNNode) {
        if root.childNode(withName: "htDVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBottleOpenerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVTDew(on root: SCNNode) {
        if root.childNode(withName: "htDVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBottleOpenerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBottleOpenerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBottleOpenerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVTStone(on root: SCNNode) {
        if root.childNode(withName: "htDVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBottleOpenerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottleOpenerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottleOpenerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVTBase(on root: SCNNode) {
        if root.childNode(withName: "htDVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottleOpenerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottleOpenerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBottleOpenerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
