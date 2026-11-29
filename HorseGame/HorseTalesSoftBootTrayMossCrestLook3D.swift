import SceneKit
import UIKit

/// Soft HT SoftBootTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHbkBlooms(on: root)
        addHbkStems(on: root)
        addHbkLeaves(on: root)
        addHbkBees(on: root)
        addHbkDew(on: root)
        addHbkGrass(on: root)
        addHbkButterfly(on: root)
        addHbkStone(on: root)
        addHbkSoil(on: root)
        addHbkCloth(on: root)
        addHbkBase(on: root)
        addHbkShadow(on: root)
        polishSoftBootTrayMossCrestMaterials(on: root)
    }

    private static func addHbkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbkStems(on root: SCNNode) {
        if root.childNode(withName: "htHbkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbkBees(on root: SCNNode) {
        if root.childNode(withName: "htHbkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbkDew(on root: SCNNode) {
        if root.childNode(withName: "htHbkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbkGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbkStone(on root: SCNNode) {
        if root.childNode(withName: "htHbkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbkSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbkCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbkBase(on root: SCNNode) {
        if root.childNode(withName: "htHbkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbkShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBootTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
