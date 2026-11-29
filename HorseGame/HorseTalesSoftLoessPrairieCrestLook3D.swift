import SceneKit
import UIKit

/// Soft HT SoftLoessPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoessPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLssBlooms(on: root)
        addLssStems(on: root)
        addLssLeaves(on: root)
        addLssBees(on: root)
        addLssDew(on: root)
        addLssGrass(on: root)
        addLssButterfly(on: root)
        addLssStone(on: root)
        addLssSoil(on: root)
        addLssCloth(on: root)
        addLssBase(on: root)
        addLssShadow(on: root)
        polishSoftLoessPrairieCrestMaterials(on: root)
    }

    private static func addLssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoessPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLssStems(on root: SCNNode) {
        if root.childNode(withName: "htLssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoessPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoessPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLssBees(on root: SCNNode) {
        if root.childNode(withName: "htLssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoessPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLssDew(on root: SCNNode) {
        if root.childNode(withName: "htLssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoessPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLssGrass(on root: SCNNode) {
        if root.childNode(withName: "htLssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoessPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoessPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLssStone(on root: SCNNode) {
        if root.childNode(withName: "htLssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoessPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLssSoil(on root: SCNNode) {
        if root.childNode(withName: "htLssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoessPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLssCloth(on root: SCNNode) {
        if root.childNode(withName: "htLssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoessPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLssBase(on root: SCNNode) {
        if root.childNode(withName: "htLssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoessPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLssShadow(on root: SCNNode) {
        if root.childNode(withName: "htLssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLssShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoessPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoessPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
