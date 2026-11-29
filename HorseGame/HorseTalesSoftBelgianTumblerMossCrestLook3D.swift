import SceneKit
import UIKit

/// Soft HT SoftBelgianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBelgianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRUBlooms(on: root)
        addBRUStems(on: root)
        addBRULeaves(on: root)
        addBRUBees(on: root)
        addBRUDew(on: root)
        addBRUGrass(on: root)
        addBRUButterfly(on: root)
        addBRUStone(on: root)
        addBRUSoil(on: root)
        addBRUCloth(on: root)
        addBRUBase(on: root)
        addBRUShadow(on: root)
        polishSoftBelgianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBelgianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRUStems(on root: SCNNode) {
        if root.childNode(withName: "htBRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBelgianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBelgianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRUBees(on root: SCNNode) {
        if root.childNode(withName: "htBRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBelgianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRUDew(on root: SCNNode) {
        if root.childNode(withName: "htBRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBelgianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBelgianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBelgianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRUStone(on root: SCNNode) {
        if root.childNode(withName: "htBRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBelgianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBelgianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBelgianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRUBase(on root: SCNNode) {
        if root.childNode(withName: "htBRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBelgianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBelgianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBelgianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
