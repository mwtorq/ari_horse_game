import SceneKit
import UIKit

/// Soft HT SoftRoundPenDragMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenDragMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBTBlooms(on: root)
        addHBTStems(on: root)
        addHBTLeaves(on: root)
        addHBTBees(on: root)
        addHBTDew(on: root)
        addHBTGrass(on: root)
        addHBTButterfly(on: root)
        addHBTStone(on: root)
        addHBTSoil(on: root)
        addHBTCloth(on: root)
        addHBTBase(on: root)
        addHBTShadow(on: root)
        polishSoftRoundPenDragMossCrestMaterials(on: root)
    }

    private static func addHBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenDragMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBTStems(on root: SCNNode) {
        if root.childNode(withName: "htHBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenDragMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenDragMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBTBees(on root: SCNNode) {
        if root.childNode(withName: "htHBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenDragMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBTDew(on root: SCNNode) {
        if root.childNode(withName: "htHBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenDragMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenDragMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenDragMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBTStone(on root: SCNNode) {
        if root.childNode(withName: "htHBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenDragMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenDragMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenDragMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBTBase(on root: SCNNode) {
        if root.childNode(withName: "htHBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenDragMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenDragMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenDragMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
