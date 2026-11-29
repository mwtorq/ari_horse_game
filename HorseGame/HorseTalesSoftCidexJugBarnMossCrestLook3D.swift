import SceneKit
import UIKit

/// Soft HT SoftCidexJugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCidexJugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFWBlooms(on: root)
        addGFWStems(on: root)
        addGFWLeaves(on: root)
        addGFWBees(on: root)
        addGFWDew(on: root)
        addGFWGrass(on: root)
        addGFWButterfly(on: root)
        addGFWStone(on: root)
        addGFWSoil(on: root)
        addGFWCloth(on: root)
        addGFWBase(on: root)
        addGFWShadow(on: root)
        polishSoftCidexJugBarnMossCrestMaterials(on: root)
    }

    private static func addGFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCidexJugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFWStems(on root: SCNNode) {
        if root.childNode(withName: "htGFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCidexJugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCidexJugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFWBees(on root: SCNNode) {
        if root.childNode(withName: "htGFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCidexJugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFWDew(on root: SCNNode) {
        if root.childNode(withName: "htGFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCidexJugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCidexJugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCidexJugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFWStone(on root: SCNNode) {
        if root.childNode(withName: "htGFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCidexJugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCidexJugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCidexJugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFWBase(on root: SCNNode) {
        if root.childNode(withName: "htGFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCidexJugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCidexJugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCidexJugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
