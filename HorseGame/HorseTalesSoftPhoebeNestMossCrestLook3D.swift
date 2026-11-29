import SceneKit
import UIKit

/// Soft HT SoftPhoebeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhoebeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIDBlooms(on: root)
        addBIDStems(on: root)
        addBIDLeaves(on: root)
        addBIDBees(on: root)
        addBIDDew(on: root)
        addBIDGrass(on: root)
        addBIDButterfly(on: root)
        addBIDStone(on: root)
        addBIDSoil(on: root)
        addBIDCloth(on: root)
        addBIDBase(on: root)
        addBIDShadow(on: root)
        polishSoftPhoebeNestMossCrestMaterials(on: root)
    }

    private static func addBIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhoebeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIDStems(on root: SCNNode) {
        if root.childNode(withName: "htBIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhoebeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhoebeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIDBees(on root: SCNNode) {
        if root.childNode(withName: "htBIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhoebeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIDDew(on root: SCNNode) {
        if root.childNode(withName: "htBIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhoebeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhoebeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhoebeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIDStone(on root: SCNNode) {
        if root.childNode(withName: "htBIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhoebeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIDBase(on root: SCNNode) {
        if root.childNode(withName: "htBIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhoebeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
