import SceneKit
import UIKit

/// Soft HT SoftBranMashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBranMashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUYBlooms(on: root)
        addAUYStems(on: root)
        addAUYLeaves(on: root)
        addAUYBees(on: root)
        addAUYDew(on: root)
        addAUYGrass(on: root)
        addAUYButterfly(on: root)
        addAUYStone(on: root)
        addAUYSoil(on: root)
        addAUYCloth(on: root)
        addAUYBase(on: root)
        addAUYShadow(on: root)
        polishSoftBranMashMossCrestMaterials(on: root)
    }

    private static func addAUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBranMashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUYStems(on root: SCNNode) {
        if root.childNode(withName: "htAUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBranMashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBranMashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUYBees(on root: SCNNode) {
        if root.childNode(withName: "htAUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBranMashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUYDew(on root: SCNNode) {
        if root.childNode(withName: "htAUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBranMashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBranMashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBranMashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUYStone(on root: SCNNode) {
        if root.childNode(withName: "htAUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBranMashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBranMashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBranMashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUYBase(on root: SCNNode) {
        if root.childNode(withName: "htAUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBranMashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBranMashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBranMashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
