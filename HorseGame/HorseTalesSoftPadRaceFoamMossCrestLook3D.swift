import SceneKit
import UIKit

/// Soft HT SoftPadRaceFoamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadRaceFoamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMTBlooms(on: root)
        addGMTStems(on: root)
        addGMTLeaves(on: root)
        addGMTBees(on: root)
        addGMTDew(on: root)
        addGMTGrass(on: root)
        addGMTButterfly(on: root)
        addGMTStone(on: root)
        addGMTSoil(on: root)
        addGMTCloth(on: root)
        addGMTBase(on: root)
        addGMTShadow(on: root)
        polishSoftPadRaceFoamMossCrestMaterials(on: root)
    }

    private static func addGMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadRaceFoamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMTStems(on root: SCNNode) {
        if root.childNode(withName: "htGMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadRaceFoamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadRaceFoamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMTBees(on root: SCNNode) {
        if root.childNode(withName: "htGMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadRaceFoamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMTDew(on root: SCNNode) {
        if root.childNode(withName: "htGMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadRaceFoamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadRaceFoamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadRaceFoamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMTStone(on root: SCNNode) {
        if root.childNode(withName: "htGMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadRaceFoamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadRaceFoamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadRaceFoamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMTBase(on root: SCNNode) {
        if root.childNode(withName: "htGMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadRaceFoamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPadRaceFoamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadRaceFoamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
