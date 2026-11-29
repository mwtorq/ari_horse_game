import SceneKit
import UIKit

/// Soft HT SoftBridgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWbiBlooms(on: root)
        addWbiStems(on: root)
        addWbiLeaves(on: root)
        addWbiBees(on: root)
        addWbiDew(on: root)
        addWbiGrass(on: root)
        addWbiButterfly(on: root)
        addWbiStone(on: root)
        addWbiSoil(on: root)
        addWbiCloth(on: root)
        addWbiBase(on: root)
        addWbiShadow(on: root)
        polishSoftBridgeMossCrestMaterials(on: root)
    }

    private static func addWbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbiStems(on root: SCNNode) {
        if root.childNode(withName: "htWbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbiBees(on root: SCNNode) {
        if root.childNode(withName: "htWbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbiDew(on root: SCNNode) {
        if root.childNode(withName: "htWbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbiStone(on root: SCNNode) {
        if root.childNode(withName: "htWbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbiBase(on root: SCNNode) {
        if root.childNode(withName: "htWbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
