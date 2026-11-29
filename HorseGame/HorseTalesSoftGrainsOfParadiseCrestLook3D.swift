import SceneKit
import UIKit

/// Soft HT SoftGrainsOfParadiseCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainsOfParadiseCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGopBlooms(on: root)
        addGopStems(on: root)
        addGopLeaves(on: root)
        addGopBees(on: root)
        addGopDew(on: root)
        addGopGrass(on: root)
        addGopButterfly(on: root)
        addGopStone(on: root)
        addGopSoil(on: root)
        addGopCloth(on: root)
        addGopBase(on: root)
        addGopShadow(on: root)
        polishSoftGrainsOfParadiseCrestMaterials(on: root)
    }

    private static func addGopBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGopBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainsOfParadiseCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGopStems(on root: SCNNode) {
        if root.childNode(withName: "htGopStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainsOfParadiseCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGopLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGopLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainsOfParadiseCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGopBees(on root: SCNNode) {
        if root.childNode(withName: "htGopBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainsOfParadiseCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGopDew(on root: SCNNode) {
        if root.childNode(withName: "htGopDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainsOfParadiseCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGopGrass(on root: SCNNode) {
        if root.childNode(withName: "htGopGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainsOfParadiseCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGopButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGopButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainsOfParadiseCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGopStone(on root: SCNNode) {
        if root.childNode(withName: "htGopStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainsOfParadiseCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGopSoil(on root: SCNNode) {
        if root.childNode(withName: "htGopSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainsOfParadiseCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGopCloth(on root: SCNNode) {
        if root.childNode(withName: "htGopCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainsOfParadiseCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGopBase(on root: SCNNode) {
        if root.childNode(withName: "htGopBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainsOfParadiseCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGopShadow(on root: SCNNode) {
        if root.childNode(withName: "htGopShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGopShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainsOfParadiseCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainsOfParadiseCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
