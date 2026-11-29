import SceneKit
import UIKit

/// Soft HT SoftKimberliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKimberliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSxiBlooms(on: root)
        addSxiStems(on: root)
        addSxiLeaves(on: root)
        addSxiBees(on: root)
        addSxiDew(on: root)
        addSxiGrass(on: root)
        addSxiButterfly(on: root)
        addSxiStone(on: root)
        addSxiSoil(on: root)
        addSxiCloth(on: root)
        addSxiBase(on: root)
        addSxiShadow(on: root)
        polishSoftKimberliteMossCrestMaterials(on: root)
    }

    private static func addSxiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSxiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softKimberliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxiStems(on root: SCNNode) {
        if root.childNode(withName: "htSxiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softKimberliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSxiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softKimberliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSxiBees(on root: SCNNode) {
        if root.childNode(withName: "htSxiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softKimberliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxiDew(on root: SCNNode) {
        if root.childNode(withName: "htSxiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softKimberliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSxiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSxiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softKimberliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSxiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSxiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softKimberliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxiStone(on root: SCNNode) {
        if root.childNode(withName: "htSxiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softKimberliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSxiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSxiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxiBase(on root: SCNNode) {
        if root.childNode(withName: "htSxiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSxiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softKimberliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKimberliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
