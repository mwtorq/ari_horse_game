import SceneKit
import UIKit

/// Soft HT SoftLionsManeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLionsManeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLioBlooms(on: root)
        addLioStems(on: root)
        addLioLeaves(on: root)
        addLioBees(on: root)
        addLioDew(on: root)
        addLioGrass(on: root)
        addLioButterfly(on: root)
        addLioStone(on: root)
        addLioSoil(on: root)
        addLioCloth(on: root)
        addLioBase(on: root)
        addLioShadow(on: root)
        polishSoftLionsManeCrestMaterials(on: root)
    }

    private static func addLioBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLioBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLionsManeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLioStems(on root: SCNNode) {
        if root.childNode(withName: "htLioStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLionsManeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLioLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLioLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLionsManeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLioBees(on root: SCNNode) {
        if root.childNode(withName: "htLioBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLionsManeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLioDew(on root: SCNNode) {
        if root.childNode(withName: "htLioDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLionsManeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLioGrass(on root: SCNNode) {
        if root.childNode(withName: "htLioGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLionsManeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLioButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLioButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLionsManeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLioStone(on root: SCNNode) {
        if root.childNode(withName: "htLioStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLionsManeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLioSoil(on root: SCNNode) {
        if root.childNode(withName: "htLioSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLionsManeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLioCloth(on root: SCNNode) {
        if root.childNode(withName: "htLioCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLionsManeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLioBase(on root: SCNNode) {
        if root.childNode(withName: "htLioBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLionsManeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLioShadow(on root: SCNNode) {
        if root.childNode(withName: "htLioShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLioShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLionsManeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLionsManeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
