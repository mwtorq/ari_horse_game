import SceneKit
import UIKit

/// Soft HT SoftMapleSamaraMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMapleSamaraMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYckBlooms(on: root)
        addYckStems(on: root)
        addYckLeaves(on: root)
        addYckBees(on: root)
        addYckDew(on: root)
        addYckGrass(on: root)
        addYckButterfly(on: root)
        addYckStone(on: root)
        addYckSoil(on: root)
        addYckCloth(on: root)
        addYckBase(on: root)
        addYckShadow(on: root)
        polishSoftMapleSamaraMossCrestMaterials(on: root)
    }

    private static func addYckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMapleSamaraMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYckStems(on root: SCNNode) {
        if root.childNode(withName: "htYckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMapleSamaraMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMapleSamaraMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYckBees(on root: SCNNode) {
        if root.childNode(withName: "htYckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMapleSamaraMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYckDew(on root: SCNNode) {
        if root.childNode(withName: "htYckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMapleSamaraMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYckGrass(on root: SCNNode) {
        if root.childNode(withName: "htYckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMapleSamaraMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMapleSamaraMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYckStone(on root: SCNNode) {
        if root.childNode(withName: "htYckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMapleSamaraMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYckSoil(on root: SCNNode) {
        if root.childNode(withName: "htYckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMapleSamaraMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYckCloth(on root: SCNNode) {
        if root.childNode(withName: "htYckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMapleSamaraMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYckBase(on root: SCNNode) {
        if root.childNode(withName: "htYckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMapleSamaraMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYckShadow(on root: SCNNode) {
        if root.childNode(withName: "htYckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYckShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMapleSamaraMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMapleSamaraMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
