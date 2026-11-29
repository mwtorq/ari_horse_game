import SceneKit
import UIKit

/// Soft HT SoftMapleLeafMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMapleLeafMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMpjBlooms(on: root)
        addMpjStems(on: root)
        addMpjLeaves(on: root)
        addMpjBees(on: root)
        addMpjDew(on: root)
        addMpjGrass(on: root)
        addMpjButterfly(on: root)
        addMpjStone(on: root)
        addMpjSoil(on: root)
        addMpjCloth(on: root)
        addMpjBase(on: root)
        addMpjShadow(on: root)
        polishSoftMapleLeafMossCrestMaterials(on: root)
    }

    private static func addMpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMapleLeafMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpjStems(on root: SCNNode) {
        if root.childNode(withName: "htMpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMapleLeafMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMapleLeafMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMpjBees(on root: SCNNode) {
        if root.childNode(withName: "htMpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMapleLeafMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpjDew(on root: SCNNode) {
        if root.childNode(withName: "htMpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMapleLeafMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htMpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMapleLeafMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMapleLeafMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpjStone(on root: SCNNode) {
        if root.childNode(withName: "htMpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMapleLeafMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htMpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapleLeafMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htMpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapleLeafMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpjBase(on root: SCNNode) {
        if root.childNode(withName: "htMpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapleLeafMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htMpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMapleLeafMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMapleLeafMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
