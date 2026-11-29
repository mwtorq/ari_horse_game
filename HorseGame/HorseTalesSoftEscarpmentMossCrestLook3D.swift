import SceneKit
import UIKit

/// Soft HT SoftEscarpmentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEscarpmentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXyeBlooms(on: root)
        addXyeStems(on: root)
        addXyeLeaves(on: root)
        addXyeBees(on: root)
        addXyeDew(on: root)
        addXyeGrass(on: root)
        addXyeButterfly(on: root)
        addXyeStone(on: root)
        addXyeSoil(on: root)
        addXyeCloth(on: root)
        addXyeBase(on: root)
        addXyeShadow(on: root)
        polishSoftEscarpmentMossCrestMaterials(on: root)
    }

    private static func addXyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEscarpmentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyeStems(on root: SCNNode) {
        if root.childNode(withName: "htXyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEscarpmentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEscarpmentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXyeBees(on root: SCNNode) {
        if root.childNode(withName: "htXyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEscarpmentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyeDew(on root: SCNNode) {
        if root.childNode(withName: "htXyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEscarpmentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htXyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEscarpmentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEscarpmentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXyeStone(on root: SCNNode) {
        if root.childNode(withName: "htXyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEscarpmentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htXyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEscarpmentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htXyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEscarpmentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyeBase(on root: SCNNode) {
        if root.childNode(withName: "htXyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEscarpmentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htXyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXyeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEscarpmentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEscarpmentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
