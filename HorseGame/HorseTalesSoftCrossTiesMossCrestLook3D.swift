import SceneKit
import UIKit

/// Soft HT SoftCrossTiesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTiesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmkBlooms(on: root)
        addFmkStems(on: root)
        addFmkLeaves(on: root)
        addFmkBees(on: root)
        addFmkDew(on: root)
        addFmkGrass(on: root)
        addFmkButterfly(on: root)
        addFmkStone(on: root)
        addFmkSoil(on: root)
        addFmkCloth(on: root)
        addFmkBase(on: root)
        addFmkShadow(on: root)
        polishSoftCrossTiesMossCrestMaterials(on: root)
    }

    private static func addFmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTiesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmkStems(on root: SCNNode) {
        if root.childNode(withName: "htFmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTiesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTiesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmkBees(on root: SCNNode) {
        if root.childNode(withName: "htFmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTiesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmkDew(on root: SCNNode) {
        if root.childNode(withName: "htFmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTiesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTiesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTiesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmkStone(on root: SCNNode) {
        if root.childNode(withName: "htFmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTiesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTiesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTiesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmkBase(on root: SCNNode) {
        if root.childNode(withName: "htFmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTiesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmkShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTiesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTiesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
