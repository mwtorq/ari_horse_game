import SceneKit
import UIKit

/// Soft HT SoftCoreSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXTBlooms(on: root)
        addJXTStems(on: root)
        addJXTLeaves(on: root)
        addJXTBees(on: root)
        addJXTDew(on: root)
        addJXTGrass(on: root)
        addJXTButterfly(on: root)
        addJXTStone(on: root)
        addJXTSoil(on: root)
        addJXTCloth(on: root)
        addJXTBase(on: root)
        addJXTShadow(on: root)
        polishSoftCoreSizeBarnMossCrestMaterials(on: root)
    }

    private static func addJXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXTStems(on root: SCNNode) {
        if root.childNode(withName: "htJXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXTBees(on root: SCNNode) {
        if root.childNode(withName: "htJXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXTDew(on root: SCNNode) {
        if root.childNode(withName: "htJXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXTStone(on root: SCNNode) {
        if root.childNode(withName: "htJXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXTBase(on root: SCNNode) {
        if root.childNode(withName: "htJXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
