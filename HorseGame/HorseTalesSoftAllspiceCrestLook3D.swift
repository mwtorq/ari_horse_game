import SceneKit
import UIKit

/// Soft HT SoftAllspiceCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAllspiceCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAlqBlooms(on: root)
        addAlqStems(on: root)
        addAlqLeaves(on: root)
        addAlqBees(on: root)
        addAlqDew(on: root)
        addAlqGrass(on: root)
        addAlqButterfly(on: root)
        addAlqStone(on: root)
        addAlqSoil(on: root)
        addAlqCloth(on: root)
        addAlqBase(on: root)
        addAlqShadow(on: root)
        polishSoftAllspiceCrestMaterials(on: root)
    }

    private static func addAlqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAlqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAllspiceCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlqStems(on root: SCNNode) {
        if root.childNode(withName: "htAlqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAllspiceCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAlqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAlqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAllspiceCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAlqBees(on root: SCNNode) {
        if root.childNode(withName: "htAlqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAllspiceCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlqDew(on root: SCNNode) {
        if root.childNode(withName: "htAlqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAllspiceCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAlqGrass(on root: SCNNode) {
        if root.childNode(withName: "htAlqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAllspiceCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAlqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAlqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAllspiceCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAlqStone(on root: SCNNode) {
        if root.childNode(withName: "htAlqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAllspiceCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAlqSoil(on root: SCNNode) {
        if root.childNode(withName: "htAlqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllspiceCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlqCloth(on root: SCNNode) {
        if root.childNode(withName: "htAlqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllspiceCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlqBase(on root: SCNNode) {
        if root.childNode(withName: "htAlqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllspiceCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAlqShadow(on root: SCNNode) {
        if root.childNode(withName: "htAlqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAlqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAllspiceCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAllspiceCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
