import SceneKit
import UIKit

/// Soft HT SoftCableCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCableCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWTBlooms(on: root)
        addCWTStems(on: root)
        addCWTLeaves(on: root)
        addCWTBees(on: root)
        addCWTDew(on: root)
        addCWTGrass(on: root)
        addCWTButterfly(on: root)
        addCWTStone(on: root)
        addCWTSoil(on: root)
        addCWTCloth(on: root)
        addCWTBase(on: root)
        addCWTShadow(on: root)
        polishSoftCableCutterMossCrestMaterials(on: root)
    }

    private static func addCWTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCableCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWTStems(on root: SCNNode) {
        if root.childNode(withName: "htCWTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCableCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCableCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWTBees(on root: SCNNode) {
        if root.childNode(withName: "htCWTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCableCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWTDew(on root: SCNNode) {
        if root.childNode(withName: "htCWTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCableCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCableCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCableCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWTStone(on root: SCNNode) {
        if root.childNode(withName: "htCWTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCableCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCableCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCableCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWTBase(on root: SCNNode) {
        if root.childNode(withName: "htCWTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCableCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCableCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCableCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
