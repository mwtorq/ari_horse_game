import SceneKit
import UIKit

/// Soft HT SoftBlanketBarShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketBarShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTVBlooms(on: root)
        addFTVStems(on: root)
        addFTVLeaves(on: root)
        addFTVBees(on: root)
        addFTVDew(on: root)
        addFTVGrass(on: root)
        addFTVButterfly(on: root)
        addFTVStone(on: root)
        addFTVSoil(on: root)
        addFTVCloth(on: root)
        addFTVBase(on: root)
        addFTVShadow(on: root)
        polishSoftBlanketBarShowMossCrestMaterials(on: root)
    }

    private static func addFTVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketBarShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTVStems(on root: SCNNode) {
        if root.childNode(withName: "htFTVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketBarShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketBarShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTVBees(on root: SCNNode) {
        if root.childNode(withName: "htFTVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketBarShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTVDew(on root: SCNNode) {
        if root.childNode(withName: "htFTVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketBarShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketBarShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketBarShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTVStone(on root: SCNNode) {
        if root.childNode(withName: "htFTVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketBarShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketBarShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketBarShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTVBase(on root: SCNNode) {
        if root.childNode(withName: "htFTVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketBarShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketBarShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketBarShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
