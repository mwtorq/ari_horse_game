import SceneKit
import UIKit

/// Soft HT SoftBridleClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOUBlooms(on: root)
        addHOUStems(on: root)
        addHOULeaves(on: root)
        addHOUBees(on: root)
        addHOUDew(on: root)
        addHOUGrass(on: root)
        addHOUButterfly(on: root)
        addHOUStone(on: root)
        addHOUSoil(on: root)
        addHOUCloth(on: root)
        addHOUBase(on: root)
        addHOUShadow(on: root)
        polishSoftBridleClockMossCrestMaterials(on: root)
    }

    private static func addHOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOUStems(on root: SCNNode) {
        if root.childNode(withName: "htHOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOUBees(on root: SCNNode) {
        if root.childNode(withName: "htHOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOUDew(on root: SCNNode) {
        if root.childNode(withName: "htHOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOUStone(on root: SCNNode) {
        if root.childNode(withName: "htHOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOUBase(on root: SCNNode) {
        if root.childNode(withName: "htHOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
