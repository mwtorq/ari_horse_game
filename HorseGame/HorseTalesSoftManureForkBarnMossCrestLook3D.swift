import SceneKit
import UIKit

/// Soft HT SoftManureForkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureForkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXTBlooms(on: root)
        addGXTStems(on: root)
        addGXTLeaves(on: root)
        addGXTBees(on: root)
        addGXTDew(on: root)
        addGXTGrass(on: root)
        addGXTButterfly(on: root)
        addGXTStone(on: root)
        addGXTSoil(on: root)
        addGXTCloth(on: root)
        addGXTBase(on: root)
        addGXTShadow(on: root)
        polishSoftManureForkBarnMossCrestMaterials(on: root)
    }

    private static func addGXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureForkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXTStems(on root: SCNNode) {
        if root.childNode(withName: "htGXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureForkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureForkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXTBees(on root: SCNNode) {
        if root.childNode(withName: "htGXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureForkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXTDew(on root: SCNNode) {
        if root.childNode(withName: "htGXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureForkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureForkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureForkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXTStone(on root: SCNNode) {
        if root.childNode(withName: "htGXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureForkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureForkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureForkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXTBase(on root: SCNNode) {
        if root.childNode(withName: "htGXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureForkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureForkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureForkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
