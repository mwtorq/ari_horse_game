import SceneKit
import UIKit

/// Soft HT SoftSorghumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSorghumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSriBlooms(on: root)
        addSriStems(on: root)
        addSriLeaves(on: root)
        addSriBees(on: root)
        addSriDew(on: root)
        addSriGrass(on: root)
        addSriButterfly(on: root)
        addSriStone(on: root)
        addSriSoil(on: root)
        addSriCloth(on: root)
        addSriBase(on: root)
        addSriShadow(on: root)
        polishSoftSorghumCrestMaterials(on: root)
    }

    private static func addSriBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSriBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSorghumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSriStems(on root: SCNNode) {
        if root.childNode(withName: "htSriStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSorghumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSriLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSriLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSorghumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSriBees(on root: SCNNode) {
        if root.childNode(withName: "htSriBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSorghumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSriDew(on root: SCNNode) {
        if root.childNode(withName: "htSriDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSorghumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSriGrass(on root: SCNNode) {
        if root.childNode(withName: "htSriGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSorghumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSriButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSriButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSorghumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSriStone(on root: SCNNode) {
        if root.childNode(withName: "htSriStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSorghumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSriSoil(on root: SCNNode) {
        if root.childNode(withName: "htSriSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSriCloth(on root: SCNNode) {
        if root.childNode(withName: "htSriCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSriBase(on root: SCNNode) {
        if root.childNode(withName: "htSriBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSriShadow(on root: SCNNode) {
        if root.childNode(withName: "htSriShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSriShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorghumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSorghumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
