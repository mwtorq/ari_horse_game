import SceneKit
import UIKit

/// Soft HT SoftLaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUbiBlooms(on: root)
        addUbiStems(on: root)
        addUbiLeaves(on: root)
        addUbiBees(on: root)
        addUbiDew(on: root)
        addUbiGrass(on: root)
        addUbiButterfly(on: root)
        addUbiStone(on: root)
        addUbiSoil(on: root)
        addUbiCloth(on: root)
        addUbiBase(on: root)
        addUbiShadow(on: root)
        polishSoftLaneMossCrestMaterials(on: root)
    }

    private static func addUbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbiStems(on root: SCNNode) {
        if root.childNode(withName: "htUbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUbiBees(on root: SCNNode) {
        if root.childNode(withName: "htUbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbiDew(on root: SCNNode) {
        if root.childNode(withName: "htUbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbiStone(on root: SCNNode) {
        if root.childNode(withName: "htUbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbiBase(on root: SCNNode) {
        if root.childNode(withName: "htUbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
