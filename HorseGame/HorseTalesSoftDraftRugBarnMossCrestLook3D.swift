import SceneKit
import UIKit

/// Soft HT SoftDraftRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDraftRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZTBlooms(on: root)
        addFZTStems(on: root)
        addFZTLeaves(on: root)
        addFZTBees(on: root)
        addFZTDew(on: root)
        addFZTGrass(on: root)
        addFZTButterfly(on: root)
        addFZTStone(on: root)
        addFZTSoil(on: root)
        addFZTCloth(on: root)
        addFZTBase(on: root)
        addFZTShadow(on: root)
        polishSoftDraftRugBarnMossCrestMaterials(on: root)
    }

    private static func addFZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDraftRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZTStems(on root: SCNNode) {
        if root.childNode(withName: "htFZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDraftRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDraftRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZTBees(on root: SCNNode) {
        if root.childNode(withName: "htFZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDraftRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZTDew(on root: SCNNode) {
        if root.childNode(withName: "htFZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDraftRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDraftRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDraftRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZTStone(on root: SCNNode) {
        if root.childNode(withName: "htFZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDraftRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDraftRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDraftRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZTBase(on root: SCNNode) {
        if root.childNode(withName: "htFZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDraftRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDraftRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDraftRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
