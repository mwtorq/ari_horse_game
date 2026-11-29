import SceneKit
import UIKit

/// Soft HT SoftStableRidgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableRidgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQPBlooms(on: root)
        addGQPStems(on: root)
        addGQPLeaves(on: root)
        addGQPBees(on: root)
        addGQPDew(on: root)
        addGQPGrass(on: root)
        addGQPButterfly(on: root)
        addGQPStone(on: root)
        addGQPSoil(on: root)
        addGQPCloth(on: root)
        addGQPBase(on: root)
        addGQPShadow(on: root)
        polishSoftStableRidgeMossCrestMaterials(on: root)
    }

    private static func addGQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableRidgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQPStems(on root: SCNNode) {
        if root.childNode(withName: "htGQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableRidgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableRidgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQPBees(on root: SCNNode) {
        if root.childNode(withName: "htGQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableRidgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQPDew(on root: SCNNode) {
        if root.childNode(withName: "htGQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableRidgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableRidgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableRidgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQPStone(on root: SCNNode) {
        if root.childNode(withName: "htGQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableRidgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableRidgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableRidgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQPBase(on root: SCNNode) {
        if root.childNode(withName: "htGQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableRidgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableRidgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableRidgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
