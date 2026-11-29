import SceneKit
import UIKit

/// Soft HT SoftServingPlatterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftServingPlatterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXEBlooms(on: root)
        addDXEStems(on: root)
        addDXELeaves(on: root)
        addDXEBees(on: root)
        addDXEDew(on: root)
        addDXEGrass(on: root)
        addDXEButterfly(on: root)
        addDXEStone(on: root)
        addDXESoil(on: root)
        addDXECloth(on: root)
        addDXEBase(on: root)
        addDXEShadow(on: root)
        polishSoftServingPlatterMossCrestMaterials(on: root)
    }

    private static func addDXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softServingPlatterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXEStems(on root: SCNNode) {
        if root.childNode(withName: "htDXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softServingPlatterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softServingPlatterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXEBees(on root: SCNNode) {
        if root.childNode(withName: "htDXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softServingPlatterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXEDew(on root: SCNNode) {
        if root.childNode(withName: "htDXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softServingPlatterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softServingPlatterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softServingPlatterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXEStone(on root: SCNNode) {
        if root.childNode(withName: "htDXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softServingPlatterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXESoil(on root: SCNNode) {
        if root.childNode(withName: "htDXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServingPlatterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXECloth(on root: SCNNode) {
        if root.childNode(withName: "htDXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServingPlatterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXEBase(on root: SCNNode) {
        if root.childNode(withName: "htDXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServingPlatterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softServingPlatterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftServingPlatterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
