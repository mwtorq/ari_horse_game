import SceneKit
import UIKit

/// Soft HT SoftPlaidThrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaidThrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBpiBlooms(on: root)
        addBpiStems(on: root)
        addBpiLeaves(on: root)
        addBpiBees(on: root)
        addBpiDew(on: root)
        addBpiGrass(on: root)
        addBpiButterfly(on: root)
        addBpiStone(on: root)
        addBpiSoil(on: root)
        addBpiCloth(on: root)
        addBpiBase(on: root)
        addBpiShadow(on: root)
        polishSoftPlaidThrowMossCrestMaterials(on: root)
    }

    private static func addBpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaidThrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpiStems(on root: SCNNode) {
        if root.childNode(withName: "htBpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaidThrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaidThrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBpiBees(on root: SCNNode) {
        if root.childNode(withName: "htBpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaidThrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpiDew(on root: SCNNode) {
        if root.childNode(withName: "htBpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaidThrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaidThrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaidThrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpiStone(on root: SCNNode) {
        if root.childNode(withName: "htBpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaidThrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaidThrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaidThrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpiBase(on root: SCNNode) {
        if root.childNode(withName: "htBpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaidThrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPlaidThrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaidThrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
