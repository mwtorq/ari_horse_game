import SceneKit
import UIKit

/// Soft HT SoftFenceSleeveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceSleeveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVTBlooms(on: root)
        addGVTStems(on: root)
        addGVTLeaves(on: root)
        addGVTBees(on: root)
        addGVTDew(on: root)
        addGVTGrass(on: root)
        addGVTButterfly(on: root)
        addGVTStone(on: root)
        addGVTSoil(on: root)
        addGVTCloth(on: root)
        addGVTBase(on: root)
        addGVTShadow(on: root)
        polishSoftFenceSleeveBarnMossCrestMaterials(on: root)
    }

    private static func addGVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceSleeveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVTStems(on root: SCNNode) {
        if root.childNode(withName: "htGVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceSleeveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceSleeveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVTBees(on root: SCNNode) {
        if root.childNode(withName: "htGVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceSleeveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVTDew(on root: SCNNode) {
        if root.childNode(withName: "htGVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceSleeveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceSleeveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceSleeveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVTStone(on root: SCNNode) {
        if root.childNode(withName: "htGVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceSleeveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceSleeveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceSleeveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVTBase(on root: SCNNode) {
        if root.childNode(withName: "htGVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceSleeveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceSleeveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceSleeveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
