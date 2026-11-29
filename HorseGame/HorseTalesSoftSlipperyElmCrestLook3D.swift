import SceneKit
import UIKit

/// Soft HT SoftSlipperyElmCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlipperyElmCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSenBlooms(on: root)
        addSenStems(on: root)
        addSenLeaves(on: root)
        addSenBees(on: root)
        addSenDew(on: root)
        addSenGrass(on: root)
        addSenButterfly(on: root)
        addSenStone(on: root)
        addSenSoil(on: root)
        addSenCloth(on: root)
        addSenBase(on: root)
        addSenShadow(on: root)
        polishSoftSlipperyElmCrestMaterials(on: root)
    }

    private static func addSenBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSenBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlipperyElmCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSenStems(on root: SCNNode) {
        if root.childNode(withName: "htSenStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlipperyElmCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSenLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSenLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlipperyElmCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSenBees(on root: SCNNode) {
        if root.childNode(withName: "htSenBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlipperyElmCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSenDew(on root: SCNNode) {
        if root.childNode(withName: "htSenDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlipperyElmCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSenGrass(on root: SCNNode) {
        if root.childNode(withName: "htSenGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlipperyElmCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSenButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSenButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlipperyElmCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSenStone(on root: SCNNode) {
        if root.childNode(withName: "htSenStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlipperyElmCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSenSoil(on root: SCNNode) {
        if root.childNode(withName: "htSenSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipperyElmCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSenCloth(on root: SCNNode) {
        if root.childNode(withName: "htSenCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipperyElmCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSenBase(on root: SCNNode) {
        if root.childNode(withName: "htSenBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipperyElmCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSenShadow(on root: SCNNode) {
        if root.childNode(withName: "htSenShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSenShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSlipperyElmCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlipperyElmCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
