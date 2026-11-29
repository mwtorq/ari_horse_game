import SceneKit
import UIKit

/// Soft HT SoftCarbideTipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarbideTipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKABlooms(on: root)
        addDKAStems(on: root)
        addDKALeaves(on: root)
        addDKABees(on: root)
        addDKADew(on: root)
        addDKAGrass(on: root)
        addDKAButterfly(on: root)
        addDKAStone(on: root)
        addDKASoil(on: root)
        addDKACloth(on: root)
        addDKABase(on: root)
        addDKAShadow(on: root)
        polishSoftCarbideTipMossCrestMaterials(on: root)
    }

    private static func addDKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarbideTipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKAStems(on root: SCNNode) {
        if root.childNode(withName: "htDKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarbideTipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarbideTipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKABees(on root: SCNNode) {
        if root.childNode(withName: "htDKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarbideTipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKADew(on root: SCNNode) {
        if root.childNode(withName: "htDKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarbideTipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarbideTipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarbideTipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKAStone(on root: SCNNode) {
        if root.childNode(withName: "htDKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarbideTipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKASoil(on root: SCNNode) {
        if root.childNode(withName: "htDKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCarbideTipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKACloth(on root: SCNNode) {
        if root.childNode(withName: "htDKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCarbideTipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKABase(on root: SCNNode) {
        if root.childNode(withName: "htDKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCarbideTipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCarbideTipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarbideTipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
