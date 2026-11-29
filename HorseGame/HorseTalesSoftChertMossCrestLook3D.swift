import SceneKit
import UIKit

/// Soft HT SoftChertMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChertMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPguBlooms(on: root)
        addPguStems(on: root)
        addPguLeaves(on: root)
        addPguBees(on: root)
        addPguDew(on: root)
        addPguGrass(on: root)
        addPguButterfly(on: root)
        addPguStone(on: root)
        addPguSoil(on: root)
        addPguCloth(on: root)
        addPguBase(on: root)
        addPguShadow(on: root)
        polishSoftChertMossCrestMaterials(on: root)
    }

    private static func addPguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChertMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPguStems(on root: SCNNode) {
        if root.childNode(withName: "htPguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChertMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChertMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPguBees(on root: SCNNode) {
        if root.childNode(withName: "htPguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChertMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPguDew(on root: SCNNode) {
        if root.childNode(withName: "htPguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChertMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPguGrass(on root: SCNNode) {
        if root.childNode(withName: "htPguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChertMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChertMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPguStone(on root: SCNNode) {
        if root.childNode(withName: "htPguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChertMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPguSoil(on root: SCNNode) {
        if root.childNode(withName: "htPguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChertMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPguCloth(on root: SCNNode) {
        if root.childNode(withName: "htPguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChertMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPguBase(on root: SCNNode) {
        if root.childNode(withName: "htPguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChertMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPguShadow(on root: SCNNode) {
        if root.childNode(withName: "htPguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPguShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChertMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChertMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
