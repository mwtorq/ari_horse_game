import SceneKit
import UIKit

/// Soft HT SoftPathEdgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPathEdgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBswBlooms(on: root)
        addBswStems(on: root)
        addBswLeaves(on: root)
        addBswBees(on: root)
        addBswDew(on: root)
        addBswGrass(on: root)
        addBswButterfly(on: root)
        addBswStone(on: root)
        addBswSoil(on: root)
        addBswCloth(on: root)
        addBswBase(on: root)
        addBswShadow(on: root)
        polishSoftPathEdgeMossCrestMaterials(on: root)
    }

    private static func addBswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPathEdgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBswStems(on root: SCNNode) {
        if root.childNode(withName: "htBswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPathEdgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPathEdgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBswBees(on root: SCNNode) {
        if root.childNode(withName: "htBswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPathEdgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBswDew(on root: SCNNode) {
        if root.childNode(withName: "htBswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPathEdgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBswGrass(on root: SCNNode) {
        if root.childNode(withName: "htBswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPathEdgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPathEdgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBswStone(on root: SCNNode) {
        if root.childNode(withName: "htBswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPathEdgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBswSoil(on root: SCNNode) {
        if root.childNode(withName: "htBswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPathEdgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBswCloth(on root: SCNNode) {
        if root.childNode(withName: "htBswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPathEdgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBswBase(on root: SCNNode) {
        if root.childNode(withName: "htBswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPathEdgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBswShadow(on root: SCNNode) {
        if root.childNode(withName: "htBswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBswShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPathEdgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPathEdgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
