import SceneKit
import UIKit

/// Soft HT SoftSideoatsCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideoatsCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSocBlooms(on: root)
        addSocStems(on: root)
        addSocLeaves(on: root)
        addSocBees(on: root)
        addSocDew(on: root)
        addSocGrass(on: root)
        addSocButterfly(on: root)
        addSocStone(on: root)
        addSocSoil(on: root)
        addSocCloth(on: root)
        addSocBase(on: root)
        addSocShadow(on: root)
        polishSoftSideoatsCrestMaterials(on: root)
    }

    private static func addSocBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSocBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideoatsCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSocStems(on root: SCNNode) {
        if root.childNode(withName: "htSocStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideoatsCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSocLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSocLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideoatsCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSocBees(on root: SCNNode) {
        if root.childNode(withName: "htSocBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideoatsCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSocDew(on root: SCNNode) {
        if root.childNode(withName: "htSocDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideoatsCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSocGrass(on root: SCNNode) {
        if root.childNode(withName: "htSocGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideoatsCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSocButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSocButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideoatsCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSocStone(on root: SCNNode) {
        if root.childNode(withName: "htSocStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideoatsCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSocSoil(on root: SCNNode) {
        if root.childNode(withName: "htSocSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideoatsCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSocCloth(on root: SCNNode) {
        if root.childNode(withName: "htSocCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideoatsCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSocBase(on root: SCNNode) {
        if root.childNode(withName: "htSocBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideoatsCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSocShadow(on root: SCNNode) {
        if root.childNode(withName: "htSocShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSocShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSideoatsCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideoatsCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
