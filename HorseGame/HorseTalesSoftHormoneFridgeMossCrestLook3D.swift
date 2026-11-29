import SceneKit
import UIKit

/// Soft HT SoftHormoneFridgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHormoneFridgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDFBlooms(on: root)
        addGDFStems(on: root)
        addGDFLeaves(on: root)
        addGDFBees(on: root)
        addGDFDew(on: root)
        addGDFGrass(on: root)
        addGDFButterfly(on: root)
        addGDFStone(on: root)
        addGDFSoil(on: root)
        addGDFCloth(on: root)
        addGDFBase(on: root)
        addGDFShadow(on: root)
        polishSoftHormoneFridgeMossCrestMaterials(on: root)
    }

    private static func addGDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHormoneFridgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDFStems(on root: SCNNode) {
        if root.childNode(withName: "htGDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHormoneFridgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHormoneFridgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDFBees(on root: SCNNode) {
        if root.childNode(withName: "htGDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHormoneFridgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDFDew(on root: SCNNode) {
        if root.childNode(withName: "htGDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHormoneFridgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHormoneFridgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHormoneFridgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDFStone(on root: SCNNode) {
        if root.childNode(withName: "htGDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHormoneFridgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHormoneFridgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHormoneFridgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDFBase(on root: SCNNode) {
        if root.childNode(withName: "htGDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHormoneFridgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHormoneFridgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHormoneFridgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
