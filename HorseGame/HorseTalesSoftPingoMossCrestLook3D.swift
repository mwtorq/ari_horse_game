import SceneKit
import UIKit

/// Soft HT SoftPingoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPingoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVswBlooms(on: root)
        addVswStems(on: root)
        addVswLeaves(on: root)
        addVswBees(on: root)
        addVswDew(on: root)
        addVswGrass(on: root)
        addVswButterfly(on: root)
        addVswStone(on: root)
        addVswSoil(on: root)
        addVswCloth(on: root)
        addVswBase(on: root)
        addVswShadow(on: root)
        polishSoftPingoMossCrestMaterials(on: root)
    }

    private static func addVswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPingoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVswStems(on root: SCNNode) {
        if root.childNode(withName: "htVswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPingoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPingoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVswBees(on root: SCNNode) {
        if root.childNode(withName: "htVswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPingoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVswDew(on root: SCNNode) {
        if root.childNode(withName: "htVswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPingoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVswGrass(on root: SCNNode) {
        if root.childNode(withName: "htVswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPingoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPingoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVswStone(on root: SCNNode) {
        if root.childNode(withName: "htVswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPingoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVswSoil(on root: SCNNode) {
        if root.childNode(withName: "htVswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPingoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVswCloth(on root: SCNNode) {
        if root.childNode(withName: "htVswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPingoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVswBase(on root: SCNNode) {
        if root.childNode(withName: "htVswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPingoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVswShadow(on root: SCNNode) {
        if root.childNode(withName: "htVswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVswShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPingoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPingoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
