import SceneKit
import UIKit

/// Soft HT SoftBlanketQuiltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketQuiltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQLBlooms(on: root)
        addHQLStems(on: root)
        addHQLLeaves(on: root)
        addHQLBees(on: root)
        addHQLDew(on: root)
        addHQLGrass(on: root)
        addHQLButterfly(on: root)
        addHQLStone(on: root)
        addHQLSoil(on: root)
        addHQLCloth(on: root)
        addHQLBase(on: root)
        addHQLShadow(on: root)
        polishSoftBlanketQuiltMossCrestMaterials(on: root)
    }

    private static func addHQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketQuiltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQLStems(on root: SCNNode) {
        if root.childNode(withName: "htHQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketQuiltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketQuiltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQLBees(on root: SCNNode) {
        if root.childNode(withName: "htHQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketQuiltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQLDew(on root: SCNNode) {
        if root.childNode(withName: "htHQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketQuiltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketQuiltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketQuiltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQLStone(on root: SCNNode) {
        if root.childNode(withName: "htHQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketQuiltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketQuiltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketQuiltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQLBase(on root: SCNNode) {
        if root.childNode(withName: "htHQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketQuiltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBlanketQuiltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketQuiltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
