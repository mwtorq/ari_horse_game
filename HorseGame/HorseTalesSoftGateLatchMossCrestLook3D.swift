import SceneKit
import UIKit

/// Soft HT SoftGateLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPquBlooms(on: root)
        addPquStems(on: root)
        addPquLeaves(on: root)
        addPquBees(on: root)
        addPquDew(on: root)
        addPquGrass(on: root)
        addPquButterfly(on: root)
        addPquStone(on: root)
        addPquSoil(on: root)
        addPquCloth(on: root)
        addPquBase(on: root)
        addPquShadow(on: root)
        polishSoftGateLatchMossCrestMaterials(on: root)
    }

    private static func addPquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPquStems(on root: SCNNode) {
        if root.childNode(withName: "htPquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPquBees(on root: SCNNode) {
        if root.childNode(withName: "htPquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPquDew(on root: SCNNode) {
        if root.childNode(withName: "htPquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPquGrass(on root: SCNNode) {
        if root.childNode(withName: "htPquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPquStone(on root: SCNNode) {
        if root.childNode(withName: "htPquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPquSoil(on root: SCNNode) {
        if root.childNode(withName: "htPquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPquCloth(on root: SCNNode) {
        if root.childNode(withName: "htPquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPquBase(on root: SCNNode) {
        if root.childNode(withName: "htPquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPquShadow(on root: SCNNode) {
        if root.childNode(withName: "htPquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPquShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
