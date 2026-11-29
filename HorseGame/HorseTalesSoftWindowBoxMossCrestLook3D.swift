import SceneKit
import UIKit

/// Soft HT SoftWindowBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindowBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMaeBlooms(on: root)
        addMaeStems(on: root)
        addMaeLeaves(on: root)
        addMaeBees(on: root)
        addMaeDew(on: root)
        addMaeGrass(on: root)
        addMaeButterfly(on: root)
        addMaeStone(on: root)
        addMaeSoil(on: root)
        addMaeCloth(on: root)
        addMaeBase(on: root)
        addMaeShadow(on: root)
        polishSoftWindowBoxMossCrestMaterials(on: root)
    }

    private static func addMaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindowBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaeStems(on root: SCNNode) {
        if root.childNode(withName: "htMaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindowBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindowBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMaeBees(on root: SCNNode) {
        if root.childNode(withName: "htMaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindowBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaeDew(on root: SCNNode) {
        if root.childNode(withName: "htMaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindowBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htMaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindowBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindowBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaeStone(on root: SCNNode) {
        if root.childNode(withName: "htMaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindowBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htMaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindowBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htMaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindowBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaeBase(on root: SCNNode) {
        if root.childNode(withName: "htMaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindowBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htMaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWindowBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindowBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
