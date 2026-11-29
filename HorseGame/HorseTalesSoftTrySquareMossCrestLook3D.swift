import SceneKit
import UIKit

/// Soft HT SoftTrySquareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrySquareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYYBlooms(on: root)
        addCYYStems(on: root)
        addCYYLeaves(on: root)
        addCYYBees(on: root)
        addCYYDew(on: root)
        addCYYGrass(on: root)
        addCYYButterfly(on: root)
        addCYYStone(on: root)
        addCYYSoil(on: root)
        addCYYCloth(on: root)
        addCYYBase(on: root)
        addCYYShadow(on: root)
        polishSoftTrySquareMossCrestMaterials(on: root)
    }

    private static func addCYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrySquareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYYStems(on root: SCNNode) {
        if root.childNode(withName: "htCYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrySquareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrySquareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYYBees(on root: SCNNode) {
        if root.childNode(withName: "htCYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrySquareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYYDew(on root: SCNNode) {
        if root.childNode(withName: "htCYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrySquareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrySquareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrySquareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYYStone(on root: SCNNode) {
        if root.childNode(withName: "htCYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrySquareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrySquareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrySquareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYYBase(on root: SCNNode) {
        if root.childNode(withName: "htCYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrySquareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrySquareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrySquareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
