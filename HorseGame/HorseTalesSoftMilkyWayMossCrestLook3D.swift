import SceneKit
import UIKit

/// Soft HT SoftMilkyWayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkyWayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKhuBlooms(on: root)
        addKhuStems(on: root)
        addKhuLeaves(on: root)
        addKhuBees(on: root)
        addKhuDew(on: root)
        addKhuGrass(on: root)
        addKhuButterfly(on: root)
        addKhuStone(on: root)
        addKhuSoil(on: root)
        addKhuCloth(on: root)
        addKhuBase(on: root)
        addKhuShadow(on: root)
        polishSoftMilkyWayMossCrestMaterials(on: root)
    }

    private static func addKhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkyWayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhuStems(on root: SCNNode) {
        if root.childNode(withName: "htKhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkyWayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkyWayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKhuBees(on root: SCNNode) {
        if root.childNode(withName: "htKhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkyWayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhuDew(on root: SCNNode) {
        if root.childNode(withName: "htKhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkyWayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htKhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkyWayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkyWayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKhuStone(on root: SCNNode) {
        if root.childNode(withName: "htKhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkyWayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htKhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyWayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htKhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyWayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhuBase(on root: SCNNode) {
        if root.childNode(withName: "htKhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyWayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htKhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKhuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyWayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkyWayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
