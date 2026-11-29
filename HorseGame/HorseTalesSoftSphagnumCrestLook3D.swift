import SceneKit
import UIKit

/// Soft HT SoftSphagnumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSphagnumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpjBlooms(on: root)
        addSpjStems(on: root)
        addSpjLeaves(on: root)
        addSpjBees(on: root)
        addSpjDew(on: root)
        addSpjGrass(on: root)
        addSpjButterfly(on: root)
        addSpjStone(on: root)
        addSpjSoil(on: root)
        addSpjCloth(on: root)
        addSpjBase(on: root)
        addSpjShadow(on: root)
        polishSoftSphagnumCrestMaterials(on: root)
    }

    private static func addSpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSphagnumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpjStems(on root: SCNNode) {
        if root.childNode(withName: "htSpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSphagnumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSphagnumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpjBees(on root: SCNNode) {
        if root.childNode(withName: "htSpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSphagnumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpjDew(on root: SCNNode) {
        if root.childNode(withName: "htSpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSphagnumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSphagnumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSphagnumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpjStone(on root: SCNNode) {
        if root.childNode(withName: "htSpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSphagnumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSphagnumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSphagnumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpjBase(on root: SCNNode) {
        if root.childNode(withName: "htSpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSphagnumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSphagnumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSphagnumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
