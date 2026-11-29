import SceneKit
import UIKit

/// Soft HT SoftSlenderWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlenderWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSlwBlooms(on: root)
        addSlwStems(on: root)
        addSlwLeaves(on: root)
        addSlwBees(on: root)
        addSlwDew(on: root)
        addSlwGrass(on: root)
        addSlwButterfly(on: root)
        addSlwStone(on: root)
        addSlwSoil(on: root)
        addSlwCloth(on: root)
        addSlwBase(on: root)
        addSlwShadow(on: root)
        polishSoftSlenderWheatCrestMaterials(on: root)
    }

    private static func addSlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlenderWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlwStems(on root: SCNNode) {
        if root.childNode(withName: "htSlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlenderWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlenderWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlwBees(on root: SCNNode) {
        if root.childNode(withName: "htSlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlenderWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlwDew(on root: SCNNode) {
        if root.childNode(withName: "htSlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlenderWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlenderWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlenderWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlwStone(on root: SCNNode) {
        if root.childNode(withName: "htSlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlenderWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlenderWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlenderWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlwBase(on root: SCNNode) {
        if root.childNode(withName: "htSlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlenderWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSlenderWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlenderWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
