import SceneKit
import UIKit

/// Soft HT SoftCyanocrustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCyanocrustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPifBlooms(on: root)
        addPifStems(on: root)
        addPifLeaves(on: root)
        addPifBees(on: root)
        addPifDew(on: root)
        addPifGrass(on: root)
        addPifButterfly(on: root)
        addPifStone(on: root)
        addPifSoil(on: root)
        addPifCloth(on: root)
        addPifBase(on: root)
        addPifShadow(on: root)
        polishSoftCyanocrustMossCrestMaterials(on: root)
    }

    private static func addPifBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPifBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCyanocrustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPifStems(on root: SCNNode) {
        if root.childNode(withName: "htPifStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCyanocrustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPifLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPifLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCyanocrustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPifBees(on root: SCNNode) {
        if root.childNode(withName: "htPifBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCyanocrustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPifDew(on root: SCNNode) {
        if root.childNode(withName: "htPifDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCyanocrustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPifGrass(on root: SCNNode) {
        if root.childNode(withName: "htPifGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCyanocrustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPifButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPifButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCyanocrustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPifStone(on root: SCNNode) {
        if root.childNode(withName: "htPifStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCyanocrustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPifSoil(on root: SCNNode) {
        if root.childNode(withName: "htPifSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCyanocrustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPifCloth(on root: SCNNode) {
        if root.childNode(withName: "htPifCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCyanocrustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPifBase(on root: SCNNode) {
        if root.childNode(withName: "htPifBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCyanocrustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPifShadow(on root: SCNNode) {
        if root.childNode(withName: "htPifShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPifShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCyanocrustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCyanocrustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
