import SceneKit
import UIKit

/// Soft HT SoftSwaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSwqBlooms(on: root)
        addSwqStems(on: root)
        addSwqLeaves(on: root)
        addSwqBees(on: root)
        addSwqDew(on: root)
        addSwqGrass(on: root)
        addSwqButterfly(on: root)
        addSwqStone(on: root)
        addSwqSoil(on: root)
        addSwqCloth(on: root)
        addSwqBase(on: root)
        addSwqShadow(on: root)
        polishSoftSwaleMossCrestMaterials(on: root)
    }

    private static func addSwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwqStems(on root: SCNNode) {
        if root.childNode(withName: "htSwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwqBees(on root: SCNNode) {
        if root.childNode(withName: "htSwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwqDew(on root: SCNNode) {
        if root.childNode(withName: "htSwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwqStone(on root: SCNNode) {
        if root.childNode(withName: "htSwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwqBase(on root: SCNNode) {
        if root.childNode(withName: "htSwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSwaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
