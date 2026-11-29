import SceneKit
import UIKit

/// Soft HT SoftMammalBoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMammalBoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAmjBlooms(on: root)
        addAmjStems(on: root)
        addAmjLeaves(on: root)
        addAmjBees(on: root)
        addAmjDew(on: root)
        addAmjGrass(on: root)
        addAmjButterfly(on: root)
        addAmjStone(on: root)
        addAmjSoil(on: root)
        addAmjCloth(on: root)
        addAmjBase(on: root)
        addAmjShadow(on: root)
        polishSoftMammalBoneMossCrestMaterials(on: root)
    }

    private static func addAmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMammalBoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmjStems(on root: SCNNode) {
        if root.childNode(withName: "htAmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMammalBoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMammalBoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAmjBees(on root: SCNNode) {
        if root.childNode(withName: "htAmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMammalBoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmjDew(on root: SCNNode) {
        if root.childNode(withName: "htAmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMammalBoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htAmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMammalBoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMammalBoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmjStone(on root: SCNNode) {
        if root.childNode(withName: "htAmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMammalBoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htAmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMammalBoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htAmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMammalBoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmjBase(on root: SCNNode) {
        if root.childNode(withName: "htAmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMammalBoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htAmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMammalBoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMammalBoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
