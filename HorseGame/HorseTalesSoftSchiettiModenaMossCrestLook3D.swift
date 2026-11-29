import SceneKit
import UIKit

/// Soft HT SoftSchiettiModenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSchiettiModenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQQBlooms(on: root)
        addBQQStems(on: root)
        addBQQLeaves(on: root)
        addBQQBees(on: root)
        addBQQDew(on: root)
        addBQQGrass(on: root)
        addBQQButterfly(on: root)
        addBQQStone(on: root)
        addBQQSoil(on: root)
        addBQQCloth(on: root)
        addBQQBase(on: root)
        addBQQShadow(on: root)
        polishSoftSchiettiModenaMossCrestMaterials(on: root)
    }

    private static func addBQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSchiettiModenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQQStems(on root: SCNNode) {
        if root.childNode(withName: "htBQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSchiettiModenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSchiettiModenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQQBees(on root: SCNNode) {
        if root.childNode(withName: "htBQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSchiettiModenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQQDew(on root: SCNNode) {
        if root.childNode(withName: "htBQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSchiettiModenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSchiettiModenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSchiettiModenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQQStone(on root: SCNNode) {
        if root.childNode(withName: "htBQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSchiettiModenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSchiettiModenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSchiettiModenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQQBase(on root: SCNNode) {
        if root.childNode(withName: "htBQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSchiettiModenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSchiettiModenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSchiettiModenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
