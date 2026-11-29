import SceneKit
import UIKit

/// Soft HT SoftBannerPurpleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerPurpleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITYBlooms(on: root)
        addITYStems(on: root)
        addITYLeaves(on: root)
        addITYBees(on: root)
        addITYDew(on: root)
        addITYGrass(on: root)
        addITYButterfly(on: root)
        addITYStone(on: root)
        addITYSoil(on: root)
        addITYCloth(on: root)
        addITYBase(on: root)
        addITYShadow(on: root)
        polishSoftBannerPurpleMossCrestMaterials(on: root)
    }

    private static func addITYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerPurpleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITYStems(on root: SCNNode) {
        if root.childNode(withName: "htITYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerPurpleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerPurpleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITYBees(on root: SCNNode) {
        if root.childNode(withName: "htITYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerPurpleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITYDew(on root: SCNNode) {
        if root.childNode(withName: "htITYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerPurpleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITYGrass(on root: SCNNode) {
        if root.childNode(withName: "htITYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerPurpleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerPurpleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITYStone(on root: SCNNode) {
        if root.childNode(withName: "htITYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerPurpleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITYSoil(on root: SCNNode) {
        if root.childNode(withName: "htITYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPurpleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITYCloth(on root: SCNNode) {
        if root.childNode(withName: "htITYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPurpleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITYBase(on root: SCNNode) {
        if root.childNode(withName: "htITYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPurpleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITYShadow(on root: SCNNode) {
        if root.childNode(withName: "htITYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerPurpleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerPurpleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
