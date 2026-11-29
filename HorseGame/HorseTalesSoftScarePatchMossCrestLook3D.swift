import SceneKit
import UIKit

/// Soft HT SoftScarePatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarePatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTpjBlooms(on: root)
        addTpjStems(on: root)
        addTpjLeaves(on: root)
        addTpjBees(on: root)
        addTpjDew(on: root)
        addTpjGrass(on: root)
        addTpjButterfly(on: root)
        addTpjStone(on: root)
        addTpjSoil(on: root)
        addTpjCloth(on: root)
        addTpjBase(on: root)
        addTpjShadow(on: root)
        polishSoftScarePatchMossCrestMaterials(on: root)
    }

    private static func addTpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarePatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpjStems(on root: SCNNode) {
        if root.childNode(withName: "htTpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarePatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarePatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTpjBees(on root: SCNNode) {
        if root.childNode(withName: "htTpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarePatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpjDew(on root: SCNNode) {
        if root.childNode(withName: "htTpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarePatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htTpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarePatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarePatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTpjStone(on root: SCNNode) {
        if root.childNode(withName: "htTpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarePatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htTpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarePatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htTpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarePatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpjBase(on root: SCNNode) {
        if root.childNode(withName: "htTpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarePatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htTpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTpjShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScarePatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarePatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
