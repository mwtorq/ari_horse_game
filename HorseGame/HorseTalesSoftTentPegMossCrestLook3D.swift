import SceneKit
import UIKit

/// Soft HT SoftTentPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTentPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMqjBlooms(on: root)
        addMqjStems(on: root)
        addMqjLeaves(on: root)
        addMqjBees(on: root)
        addMqjDew(on: root)
        addMqjGrass(on: root)
        addMqjButterfly(on: root)
        addMqjStone(on: root)
        addMqjSoil(on: root)
        addMqjCloth(on: root)
        addMqjBase(on: root)
        addMqjShadow(on: root)
        polishSoftTentPegMossCrestMaterials(on: root)
    }

    private static func addMqjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMqjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTentPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqjStems(on root: SCNNode) {
        if root.childNode(withName: "htMqjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTentPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMqjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMqjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTentPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMqjBees(on root: SCNNode) {
        if root.childNode(withName: "htMqjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTentPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqjDew(on root: SCNNode) {
        if root.childNode(withName: "htMqjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTentPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMqjGrass(on root: SCNNode) {
        if root.childNode(withName: "htMqjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTentPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMqjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMqjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTentPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMqjStone(on root: SCNNode) {
        if root.childNode(withName: "htMqjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTentPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMqjSoil(on root: SCNNode) {
        if root.childNode(withName: "htMqjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTentPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqjCloth(on root: SCNNode) {
        if root.childNode(withName: "htMqjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTentPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqjBase(on root: SCNNode) {
        if root.childNode(withName: "htMqjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTentPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMqjShadow(on root: SCNNode) {
        if root.childNode(withName: "htMqjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMqjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTentPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTentPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
