import SceneKit
import UIKit

/// Soft HT SoftLugWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLugWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECTBlooms(on: root)
        addECTStems(on: root)
        addECTLeaves(on: root)
        addECTBees(on: root)
        addECTDew(on: root)
        addECTGrass(on: root)
        addECTButterfly(on: root)
        addECTStone(on: root)
        addECTSoil(on: root)
        addECTCloth(on: root)
        addECTBase(on: root)
        addECTShadow(on: root)
        polishSoftLugWrenchMossCrestMaterials(on: root)
    }

    private static func addECTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLugWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECTStems(on root: SCNNode) {
        if root.childNode(withName: "htECTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLugWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLugWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECTBees(on root: SCNNode) {
        if root.childNode(withName: "htECTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLugWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECTDew(on root: SCNNode) {
        if root.childNode(withName: "htECTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLugWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECTGrass(on root: SCNNode) {
        if root.childNode(withName: "htECTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLugWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLugWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECTStone(on root: SCNNode) {
        if root.childNode(withName: "htECTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLugWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECTSoil(on root: SCNNode) {
        if root.childNode(withName: "htECTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLugWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECTCloth(on root: SCNNode) {
        if root.childNode(withName: "htECTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLugWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECTBase(on root: SCNNode) {
        if root.childNode(withName: "htECTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLugWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECTShadow(on root: SCNNode) {
        if root.childNode(withName: "htECTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLugWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLugWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
