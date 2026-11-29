import SceneKit
import UIKit

/// Soft HT SoftBlueJayNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueJayNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIQBlooms(on: root)
        addBIQStems(on: root)
        addBIQLeaves(on: root)
        addBIQBees(on: root)
        addBIQDew(on: root)
        addBIQGrass(on: root)
        addBIQButterfly(on: root)
        addBIQStone(on: root)
        addBIQSoil(on: root)
        addBIQCloth(on: root)
        addBIQBase(on: root)
        addBIQShadow(on: root)
        polishSoftBlueJayNestMossCrestMaterials(on: root)
    }

    private static func addBIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueJayNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIQStems(on root: SCNNode) {
        if root.childNode(withName: "htBIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueJayNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueJayNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIQBees(on root: SCNNode) {
        if root.childNode(withName: "htBIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueJayNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIQDew(on root: SCNNode) {
        if root.childNode(withName: "htBIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueJayNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueJayNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueJayNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIQStone(on root: SCNNode) {
        if root.childNode(withName: "htBIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueJayNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlueJayNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlueJayNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIQBase(on root: SCNNode) {
        if root.childNode(withName: "htBIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlueJayNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlueJayNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueJayNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
