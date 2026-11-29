import SceneKit
import UIKit

/// Soft HT SoftAshKeyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAshKeyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZckBlooms(on: root)
        addZckStems(on: root)
        addZckLeaves(on: root)
        addZckBees(on: root)
        addZckDew(on: root)
        addZckGrass(on: root)
        addZckButterfly(on: root)
        addZckStone(on: root)
        addZckSoil(on: root)
        addZckCloth(on: root)
        addZckBase(on: root)
        addZckShadow(on: root)
        polishSoftAshKeyMossCrestMaterials(on: root)
    }

    private static func addZckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAshKeyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZckStems(on root: SCNNode) {
        if root.childNode(withName: "htZckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAshKeyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAshKeyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZckBees(on root: SCNNode) {
        if root.childNode(withName: "htZckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAshKeyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZckDew(on root: SCNNode) {
        if root.childNode(withName: "htZckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAshKeyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZckGrass(on root: SCNNode) {
        if root.childNode(withName: "htZckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAshKeyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAshKeyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZckStone(on root: SCNNode) {
        if root.childNode(withName: "htZckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAshKeyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZckSoil(on root: SCNNode) {
        if root.childNode(withName: "htZckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshKeyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZckCloth(on root: SCNNode) {
        if root.childNode(withName: "htZckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshKeyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZckBase(on root: SCNNode) {
        if root.childNode(withName: "htZckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshKeyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZckShadow(on root: SCNNode) {
        if root.childNode(withName: "htZckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZckShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAshKeyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAshKeyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
