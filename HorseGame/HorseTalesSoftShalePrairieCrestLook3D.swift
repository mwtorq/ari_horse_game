import SceneKit
import UIKit

/// Soft HT SoftShalePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShalePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShjBlooms(on: root)
        addShjStems(on: root)
        addShjLeaves(on: root)
        addShjBees(on: root)
        addShjDew(on: root)
        addShjGrass(on: root)
        addShjButterfly(on: root)
        addShjStone(on: root)
        addShjSoil(on: root)
        addShjCloth(on: root)
        addShjBase(on: root)
        addShjShadow(on: root)
        polishSoftShalePrairieCrestMaterials(on: root)
    }

    private static func addShjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShalePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShjStems(on root: SCNNode) {
        if root.childNode(withName: "htShjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShalePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShalePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShjBees(on root: SCNNode) {
        if root.childNode(withName: "htShjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShalePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShjDew(on root: SCNNode) {
        if root.childNode(withName: "htShjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShalePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShjGrass(on root: SCNNode) {
        if root.childNode(withName: "htShjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShalePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShalePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShjStone(on root: SCNNode) {
        if root.childNode(withName: "htShjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShalePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShjSoil(on root: SCNNode) {
        if root.childNode(withName: "htShjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShalePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShjCloth(on root: SCNNode) {
        if root.childNode(withName: "htShjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShalePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShjBase(on root: SCNNode) {
        if root.childNode(withName: "htShjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShalePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShjShadow(on root: SCNNode) {
        if root.childNode(withName: "htShjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShalePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShalePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
