import SceneKit
import UIKit

/// Soft HT SoftBottlebrushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBottlebrushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbqBlooms(on: root)
        addBbqStems(on: root)
        addBbqLeaves(on: root)
        addBbqBees(on: root)
        addBbqDew(on: root)
        addBbqGrass(on: root)
        addBbqButterfly(on: root)
        addBbqStone(on: root)
        addBbqSoil(on: root)
        addBbqCloth(on: root)
        addBbqBase(on: root)
        addBbqShadow(on: root)
        polishSoftBottlebrushCrestMaterials(on: root)
    }

    private static func addBbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBottlebrushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbqStems(on root: SCNNode) {
        if root.childNode(withName: "htBbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBottlebrushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBottlebrushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbqBees(on root: SCNNode) {
        if root.childNode(withName: "htBbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBottlebrushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbqDew(on root: SCNNode) {
        if root.childNode(withName: "htBbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBottlebrushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBottlebrushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBottlebrushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbqStone(on root: SCNNode) {
        if root.childNode(withName: "htBbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBottlebrushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottlebrushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottlebrushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbqBase(on root: SCNNode) {
        if root.childNode(withName: "htBbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottlebrushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBottlebrushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBottlebrushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
