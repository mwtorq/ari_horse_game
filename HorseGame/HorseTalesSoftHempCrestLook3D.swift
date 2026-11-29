import SceneKit
import UIKit

/// Soft HT SoftHempCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHempCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHmqBlooms(on: root)
        addHmqStems(on: root)
        addHmqLeaves(on: root)
        addHmqBees(on: root)
        addHmqDew(on: root)
        addHmqGrass(on: root)
        addHmqButterfly(on: root)
        addHmqStone(on: root)
        addHmqSoil(on: root)
        addHmqCloth(on: root)
        addHmqBase(on: root)
        addHmqShadow(on: root)
        polishSoftHempCrestMaterials(on: root)
    }

    private static func addHmqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHempCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmqStems(on root: SCNNode) {
        if root.childNode(withName: "htHmqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHempCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHempCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmqBees(on root: SCNNode) {
        if root.childNode(withName: "htHmqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHempCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmqDew(on root: SCNNode) {
        if root.childNode(withName: "htHmqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHempCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmqGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHempCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHempCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmqStone(on root: SCNNode) {
        if root.childNode(withName: "htHmqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHempCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmqSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHempCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmqCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHempCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmqBase(on root: SCNNode) {
        if root.childNode(withName: "htHmqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHempCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmqShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHempCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHempCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
