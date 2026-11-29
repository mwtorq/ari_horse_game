import SceneKit
import UIKit

/// Soft HT SoftCopperShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCopperShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFZBlooms(on: root)
        addCFZStems(on: root)
        addCFZLeaves(on: root)
        addCFZBees(on: root)
        addCFZDew(on: root)
        addCFZGrass(on: root)
        addCFZButterfly(on: root)
        addCFZStone(on: root)
        addCFZSoil(on: root)
        addCFZCloth(on: root)
        addCFZBase(on: root)
        addCFZShadow(on: root)
        polishSoftCopperShoeMossCrestMaterials(on: root)
    }

    private static func addCFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCopperShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFZStems(on root: SCNNode) {
        if root.childNode(withName: "htCFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCopperShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCopperShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFZBees(on root: SCNNode) {
        if root.childNode(withName: "htCFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCopperShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFZDew(on root: SCNNode) {
        if root.childNode(withName: "htCFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCopperShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCopperShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCopperShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFZStone(on root: SCNNode) {
        if root.childNode(withName: "htCFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCopperShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCopperShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCopperShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFZBase(on root: SCNNode) {
        if root.childNode(withName: "htCFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCopperShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCopperShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCopperShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
