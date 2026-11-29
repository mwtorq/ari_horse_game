import SceneKit
import UIKit

/// Soft HT SoftSunburstCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunburstCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSurBlooms(on: root)
        addSurStems(on: root)
        addSurLeaves(on: root)
        addSurBees(on: root)
        addSurDew(on: root)
        addSurGrass(on: root)
        addSurButterfly(on: root)
        addSurStone(on: root)
        addSurSoil(on: root)
        addSurCloth(on: root)
        addSurBase(on: root)
        addSurShadow(on: root)
        polishSoftSunburstCrestMaterials(on: root)
    }

    private static func addSurBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSurBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunburstCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSurStems(on root: SCNNode) {
        if root.childNode(withName: "htSurStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunburstCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSurLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSurLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunburstCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSurBees(on root: SCNNode) {
        if root.childNode(withName: "htSurBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunburstCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSurDew(on root: SCNNode) {
        if root.childNode(withName: "htSurDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunburstCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSurGrass(on root: SCNNode) {
        if root.childNode(withName: "htSurGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunburstCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSurButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSurButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunburstCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSurStone(on root: SCNNode) {
        if root.childNode(withName: "htSurStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunburstCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSurSoil(on root: SCNNode) {
        if root.childNode(withName: "htSurSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunburstCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSurCloth(on root: SCNNode) {
        if root.childNode(withName: "htSurCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunburstCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSurBase(on root: SCNNode) {
        if root.childNode(withName: "htSurBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunburstCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSurShadow(on root: SCNNode) {
        if root.childNode(withName: "htSurShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSurShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSunburstCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunburstCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
