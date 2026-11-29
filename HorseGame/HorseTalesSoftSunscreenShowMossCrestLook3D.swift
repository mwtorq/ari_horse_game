import SceneKit
import UIKit

/// Soft HT SoftSunscreenShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSunscreenShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAYBlooms(on: root)
        addGAYStems(on: root)
        addGAYLeaves(on: root)
        addGAYBees(on: root)
        addGAYDew(on: root)
        addGAYGrass(on: root)
        addGAYButterfly(on: root)
        addGAYStone(on: root)
        addGAYSoil(on: root)
        addGAYCloth(on: root)
        addGAYBase(on: root)
        addGAYShadow(on: root)
        polishSoftSunscreenShowMossCrestMaterials(on: root)
    }

    private static func addGAYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSunscreenShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAYStems(on root: SCNNode) {
        if root.childNode(withName: "htGAYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSunscreenShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSunscreenShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAYBees(on root: SCNNode) {
        if root.childNode(withName: "htGAYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSunscreenShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAYDew(on root: SCNNode) {
        if root.childNode(withName: "htGAYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSunscreenShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSunscreenShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSunscreenShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAYStone(on root: SCNNode) {
        if root.childNode(withName: "htGAYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSunscreenShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSunscreenShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSunscreenShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAYBase(on root: SCNNode) {
        if root.childNode(withName: "htGAYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSunscreenShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSunscreenShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSunscreenShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
