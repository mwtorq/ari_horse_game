import SceneKit
import UIKit

/// Soft HT SoftCoolingTentBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolingTentBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJTBlooms(on: root)
        addGJTStems(on: root)
        addGJTLeaves(on: root)
        addGJTBees(on: root)
        addGJTDew(on: root)
        addGJTGrass(on: root)
        addGJTButterfly(on: root)
        addGJTStone(on: root)
        addGJTSoil(on: root)
        addGJTCloth(on: root)
        addGJTBase(on: root)
        addGJTShadow(on: root)
        polishSoftCoolingTentBarnMossCrestMaterials(on: root)
    }

    private static func addGJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolingTentBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJTStems(on root: SCNNode) {
        if root.childNode(withName: "htGJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolingTentBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolingTentBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJTBees(on root: SCNNode) {
        if root.childNode(withName: "htGJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolingTentBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJTDew(on root: SCNNode) {
        if root.childNode(withName: "htGJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolingTentBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolingTentBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolingTentBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJTStone(on root: SCNNode) {
        if root.childNode(withName: "htGJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolingTentBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoolingTentBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoolingTentBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJTBase(on root: SCNNode) {
        if root.childNode(withName: "htGJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoolingTentBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoolingTentBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolingTentBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
