import SceneKit
import UIKit

/// Soft HT SoftBottomlandCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBottomlandCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBtmBlooms(on: root)
        addBtmStems(on: root)
        addBtmLeaves(on: root)
        addBtmBees(on: root)
        addBtmDew(on: root)
        addBtmGrass(on: root)
        addBtmButterfly(on: root)
        addBtmStone(on: root)
        addBtmSoil(on: root)
        addBtmCloth(on: root)
        addBtmBase(on: root)
        addBtmShadow(on: root)
        polishSoftBottomlandCrestMaterials(on: root)
    }

    private static func addBtmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBottomlandCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtmStems(on root: SCNNode) {
        if root.childNode(withName: "htBtmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBottomlandCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBottomlandCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtmBees(on root: SCNNode) {
        if root.childNode(withName: "htBtmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBottomlandCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtmDew(on root: SCNNode) {
        if root.childNode(withName: "htBtmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBottomlandCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtmGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBottomlandCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBottomlandCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtmStone(on root: SCNNode) {
        if root.childNode(withName: "htBtmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBottomlandCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtmSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottomlandCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtmCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottomlandCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtmBase(on root: SCNNode) {
        if root.childNode(withName: "htBtmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottomlandCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtmShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtmShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottomlandCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBottomlandCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
