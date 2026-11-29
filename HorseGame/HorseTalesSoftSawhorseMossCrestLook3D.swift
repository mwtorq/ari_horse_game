import SceneKit
import UIKit

/// Soft HT SoftSawhorseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSawhorseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBqeBlooms(on: root)
        addBqeStems(on: root)
        addBqeLeaves(on: root)
        addBqeBees(on: root)
        addBqeDew(on: root)
        addBqeGrass(on: root)
        addBqeButterfly(on: root)
        addBqeStone(on: root)
        addBqeSoil(on: root)
        addBqeCloth(on: root)
        addBqeBase(on: root)
        addBqeShadow(on: root)
        polishSoftSawhorseMossCrestMaterials(on: root)
    }

    private static func addBqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSawhorseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBqeStems(on root: SCNNode) {
        if root.childNode(withName: "htBqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSawhorseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSawhorseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBqeBees(on root: SCNNode) {
        if root.childNode(withName: "htBqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSawhorseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBqeDew(on root: SCNNode) {
        if root.childNode(withName: "htBqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSawhorseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htBqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSawhorseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSawhorseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBqeStone(on root: SCNNode) {
        if root.childNode(withName: "htBqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSawhorseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htBqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSawhorseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htBqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSawhorseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBqeBase(on root: SCNNode) {
        if root.childNode(withName: "htBqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSawhorseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htBqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqeShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSawhorseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSawhorseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
