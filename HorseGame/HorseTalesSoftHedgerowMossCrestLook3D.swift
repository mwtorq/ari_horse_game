import SceneKit
import UIKit

/// Soft HT SoftHedgerowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHedgerowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIbiBlooms(on: root)
        addIbiStems(on: root)
        addIbiLeaves(on: root)
        addIbiBees(on: root)
        addIbiDew(on: root)
        addIbiGrass(on: root)
        addIbiButterfly(on: root)
        addIbiStone(on: root)
        addIbiSoil(on: root)
        addIbiCloth(on: root)
        addIbiBase(on: root)
        addIbiShadow(on: root)
        polishSoftHedgerowMossCrestMaterials(on: root)
    }

    private static func addIbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHedgerowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbiStems(on root: SCNNode) {
        if root.childNode(withName: "htIbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHedgerowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHedgerowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbiBees(on root: SCNNode) {
        if root.childNode(withName: "htIbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHedgerowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbiDew(on root: SCNNode) {
        if root.childNode(withName: "htIbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHedgerowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHedgerowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHedgerowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbiStone(on root: SCNNode) {
        if root.childNode(withName: "htIbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHedgerowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHedgerowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHedgerowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbiBase(on root: SCNNode) {
        if root.childNode(withName: "htIbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHedgerowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHedgerowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHedgerowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
