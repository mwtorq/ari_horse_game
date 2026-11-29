import SceneKit
import UIKit

/// Soft HT SoftCliffBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCliffBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addClzBlooms(on: root)
        addClzStems(on: root)
        addClzLeaves(on: root)
        addClzBees(on: root)
        addClzDew(on: root)
        addClzGrass(on: root)
        addClzButterfly(on: root)
        addClzStone(on: root)
        addClzSoil(on: root)
        addClzCloth(on: root)
        addClzBase(on: root)
        addClzShadow(on: root)
        polishSoftCliffBlazingCrestMaterials(on: root)
    }

    private static func addClzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCliffBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClzStems(on root: SCNNode) {
        if root.childNode(withName: "htClzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCliffBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCliffBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClzBees(on root: SCNNode) {
        if root.childNode(withName: "htClzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCliffBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClzDew(on root: SCNNode) {
        if root.childNode(withName: "htClzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCliffBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClzGrass(on root: SCNNode) {
        if root.childNode(withName: "htClzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCliffBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCliffBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClzStone(on root: SCNNode) {
        if root.childNode(withName: "htClzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCliffBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClzSoil(on root: SCNNode) {
        if root.childNode(withName: "htClzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClzCloth(on root: SCNNode) {
        if root.childNode(withName: "htClzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClzBase(on root: SCNNode) {
        if root.childNode(withName: "htClzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClzShadow(on root: SCNNode) {
        if root.childNode(withName: "htClzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClzShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCliffBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
