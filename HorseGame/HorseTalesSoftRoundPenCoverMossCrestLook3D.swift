import SceneKit
import UIKit

/// Soft HT SoftRoundPenCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXZBlooms(on: root)
        addFXZStems(on: root)
        addFXZLeaves(on: root)
        addFXZBees(on: root)
        addFXZDew(on: root)
        addFXZGrass(on: root)
        addFXZButterfly(on: root)
        addFXZStone(on: root)
        addFXZSoil(on: root)
        addFXZCloth(on: root)
        addFXZBase(on: root)
        addFXZShadow(on: root)
        polishSoftRoundPenCoverMossCrestMaterials(on: root)
    }

    private static func addFXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXZStems(on root: SCNNode) {
        if root.childNode(withName: "htFXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXZBees(on root: SCNNode) {
        if root.childNode(withName: "htFXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXZDew(on root: SCNNode) {
        if root.childNode(withName: "htFXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXZStone(on root: SCNNode) {
        if root.childNode(withName: "htFXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXZBase(on root: SCNNode) {
        if root.childNode(withName: "htFXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
