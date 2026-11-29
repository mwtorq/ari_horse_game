import SceneKit
import UIKit

/// Soft HT SoftShaftRodBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftRodBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGTBlooms(on: root)
        addKGTStems(on: root)
        addKGTLeaves(on: root)
        addKGTBees(on: root)
        addKGTDew(on: root)
        addKGTGrass(on: root)
        addKGTButterfly(on: root)
        addKGTStone(on: root)
        addKGTSoil(on: root)
        addKGTCloth(on: root)
        addKGTBase(on: root)
        addKGTShadow(on: root)
        polishSoftShaftRodBarnMossCrestMaterials(on: root)
    }

    private static func addKGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftRodBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGTStems(on root: SCNNode) {
        if root.childNode(withName: "htKGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftRodBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftRodBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGTBees(on root: SCNNode) {
        if root.childNode(withName: "htKGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftRodBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGTDew(on root: SCNNode) {
        if root.childNode(withName: "htKGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftRodBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftRodBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftRodBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGTStone(on root: SCNNode) {
        if root.childNode(withName: "htKGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftRodBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftRodBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftRodBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGTBase(on root: SCNNode) {
        if root.childNode(withName: "htKGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftRodBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftRodBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftRodBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
