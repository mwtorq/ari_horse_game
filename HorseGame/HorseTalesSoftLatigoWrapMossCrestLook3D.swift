import SceneKit
import UIKit

/// Soft HT SoftLatigoWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatigoWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUTBlooms(on: root)
        addBUTStems(on: root)
        addBUTLeaves(on: root)
        addBUTBees(on: root)
        addBUTDew(on: root)
        addBUTGrass(on: root)
        addBUTButterfly(on: root)
        addBUTStone(on: root)
        addBUTSoil(on: root)
        addBUTCloth(on: root)
        addBUTBase(on: root)
        addBUTShadow(on: root)
        polishSoftLatigoWrapMossCrestMaterials(on: root)
    }

    private static func addBUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatigoWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUTStems(on root: SCNNode) {
        if root.childNode(withName: "htBUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatigoWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatigoWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUTBees(on root: SCNNode) {
        if root.childNode(withName: "htBUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatigoWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUTDew(on root: SCNNode) {
        if root.childNode(withName: "htBUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatigoWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatigoWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatigoWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUTStone(on root: SCNNode) {
        if root.childNode(withName: "htBUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatigoWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLatigoWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLatigoWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUTBase(on root: SCNNode) {
        if root.childNode(withName: "htBUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLatigoWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLatigoWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatigoWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
