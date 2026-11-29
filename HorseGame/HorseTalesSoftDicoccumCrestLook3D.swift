import SceneKit
import UIKit

/// Soft HT SoftDicoccumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDicoccumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWkkBlooms(on: root)
        addWkkStems(on: root)
        addWkkLeaves(on: root)
        addWkkBees(on: root)
        addWkkDew(on: root)
        addWkkGrass(on: root)
        addWkkButterfly(on: root)
        addWkkStone(on: root)
        addWkkSoil(on: root)
        addWkkCloth(on: root)
        addWkkBase(on: root)
        addWkkShadow(on: root)
        polishSoftDicoccumCrestMaterials(on: root)
    }

    private static func addWkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDicoccumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkkStems(on root: SCNNode) {
        if root.childNode(withName: "htWkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDicoccumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDicoccumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWkkBees(on root: SCNNode) {
        if root.childNode(withName: "htWkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDicoccumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkkDew(on root: SCNNode) {
        if root.childNode(withName: "htWkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDicoccumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htWkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDicoccumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDicoccumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWkkStone(on root: SCNNode) {
        if root.childNode(withName: "htWkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDicoccumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htWkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDicoccumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htWkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDicoccumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkkBase(on root: SCNNode) {
        if root.childNode(withName: "htWkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDicoccumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htWkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWkkShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDicoccumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDicoccumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
