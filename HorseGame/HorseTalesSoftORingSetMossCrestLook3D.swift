import SceneKit
import UIKit

/// Soft HT SoftORingSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftORingSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOTBlooms(on: root)
        addCOTStems(on: root)
        addCOTLeaves(on: root)
        addCOTBees(on: root)
        addCOTDew(on: root)
        addCOTGrass(on: root)
        addCOTButterfly(on: root)
        addCOTStone(on: root)
        addCOTSoil(on: root)
        addCOTCloth(on: root)
        addCOTBase(on: root)
        addCOTShadow(on: root)
        polishSoftORingSetMossCrestMaterials(on: root)
    }

    private static func addCOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softORingSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOTStems(on root: SCNNode) {
        if root.childNode(withName: "htCOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softORingSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softORingSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOTBees(on root: SCNNode) {
        if root.childNode(withName: "htCOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softORingSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOTDew(on root: SCNNode) {
        if root.childNode(withName: "htCOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softORingSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softORingSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softORingSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOTStone(on root: SCNNode) {
        if root.childNode(withName: "htCOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softORingSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softORingSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softORingSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOTBase(on root: SCNNode) {
        if root.childNode(withName: "htCOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softORingSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softORingSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftORingSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
