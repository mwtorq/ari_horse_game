import SceneKit
import UIKit

/// Soft HT SoftFretSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFretSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCYBlooms(on: root)
        addDCYStems(on: root)
        addDCYLeaves(on: root)
        addDCYBees(on: root)
        addDCYDew(on: root)
        addDCYGrass(on: root)
        addDCYButterfly(on: root)
        addDCYStone(on: root)
        addDCYSoil(on: root)
        addDCYCloth(on: root)
        addDCYBase(on: root)
        addDCYShadow(on: root)
        polishSoftFretSawMossCrestMaterials(on: root)
    }

    private static func addDCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFretSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCYStems(on root: SCNNode) {
        if root.childNode(withName: "htDCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFretSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFretSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCYBees(on root: SCNNode) {
        if root.childNode(withName: "htDCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFretSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCYDew(on root: SCNNode) {
        if root.childNode(withName: "htDCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFretSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFretSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFretSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCYStone(on root: SCNNode) {
        if root.childNode(withName: "htDCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFretSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFretSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFretSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCYBase(on root: SCNNode) {
        if root.childNode(withName: "htDCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFretSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFretSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFretSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
