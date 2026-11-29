import SceneKit
import UIKit

/// Soft HT SoftCakeStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCakeStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUnaBlooms(on: root)
        addUnaStems(on: root)
        addUnaLeaves(on: root)
        addUnaBees(on: root)
        addUnaDew(on: root)
        addUnaGrass(on: root)
        addUnaButterfly(on: root)
        addUnaStone(on: root)
        addUnaSoil(on: root)
        addUnaCloth(on: root)
        addUnaBase(on: root)
        addUnaShadow(on: root)
        polishSoftCakeStandMossCrestMaterials(on: root)
    }

    private static func addUnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCakeStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUnaStems(on root: SCNNode) {
        if root.childNode(withName: "htUnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCakeStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCakeStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUnaBees(on root: SCNNode) {
        if root.childNode(withName: "htUnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCakeStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUnaDew(on root: SCNNode) {
        if root.childNode(withName: "htUnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCakeStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htUnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCakeStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCakeStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUnaStone(on root: SCNNode) {
        if root.childNode(withName: "htUnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCakeStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htUnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCakeStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htUnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCakeStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUnaBase(on root: SCNNode) {
        if root.childNode(withName: "htUnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCakeStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htUnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUnaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCakeStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCakeStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
