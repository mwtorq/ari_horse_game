import SceneKit
import UIKit

/// Soft HT SoftCrossTieLeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieLeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDTBlooms(on: root)
        addHDTStems(on: root)
        addHDTLeaves(on: root)
        addHDTBees(on: root)
        addHDTDew(on: root)
        addHDTGrass(on: root)
        addHDTButterfly(on: root)
        addHDTStone(on: root)
        addHDTSoil(on: root)
        addHDTCloth(on: root)
        addHDTBase(on: root)
        addHDTShadow(on: root)
        polishSoftCrossTieLeadMossCrestMaterials(on: root)
    }

    private static func addHDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieLeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDTStems(on root: SCNNode) {
        if root.childNode(withName: "htHDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieLeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieLeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDTBees(on root: SCNNode) {
        if root.childNode(withName: "htHDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieLeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDTDew(on root: SCNNode) {
        if root.childNode(withName: "htHDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieLeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieLeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieLeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDTStone(on root: SCNNode) {
        if root.childNode(withName: "htHDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieLeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieLeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieLeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDTBase(on root: SCNNode) {
        if root.childNode(withName: "htHDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieLeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieLeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieLeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
