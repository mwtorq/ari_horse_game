import SceneKit
import UIKit

/// Soft HT SoftPainterTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPainterTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGYBlooms(on: root)
        addDGYStems(on: root)
        addDGYLeaves(on: root)
        addDGYBees(on: root)
        addDGYDew(on: root)
        addDGYGrass(on: root)
        addDGYButterfly(on: root)
        addDGYStone(on: root)
        addDGYSoil(on: root)
        addDGYCloth(on: root)
        addDGYBase(on: root)
        addDGYShadow(on: root)
        polishSoftPainterTapeMossCrestMaterials(on: root)
    }

    private static func addDGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPainterTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGYStems(on root: SCNNode) {
        if root.childNode(withName: "htDGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPainterTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPainterTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGYBees(on root: SCNNode) {
        if root.childNode(withName: "htDGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPainterTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGYDew(on root: SCNNode) {
        if root.childNode(withName: "htDGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPainterTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPainterTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPainterTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGYStone(on root: SCNNode) {
        if root.childNode(withName: "htDGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPainterTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPainterTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPainterTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGYBase(on root: SCNNode) {
        if root.childNode(withName: "htDGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPainterTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPainterTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPainterTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
