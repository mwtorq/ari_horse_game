import SceneKit
import UIKit

/// Soft HT SoftBarClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCULBlooms(on: root)
        addCULStems(on: root)
        addCULLeaves(on: root)
        addCULBees(on: root)
        addCULDew(on: root)
        addCULGrass(on: root)
        addCULButterfly(on: root)
        addCULStone(on: root)
        addCULSoil(on: root)
        addCULCloth(on: root)
        addCULBase(on: root)
        addCULShadow(on: root)
        polishSoftBarClampMossCrestMaterials(on: root)
    }

    private static func addCULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCULStems(on root: SCNNode) {
        if root.childNode(withName: "htCULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCULBees(on root: SCNNode) {
        if root.childNode(withName: "htCULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCULDew(on root: SCNNode) {
        if root.childNode(withName: "htCULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCULGrass(on root: SCNNode) {
        if root.childNode(withName: "htCULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCULStone(on root: SCNNode) {
        if root.childNode(withName: "htCULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCULSoil(on root: SCNNode) {
        if root.childNode(withName: "htCULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCULCloth(on root: SCNNode) {
        if root.childNode(withName: "htCULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCULBase(on root: SCNNode) {
        if root.childNode(withName: "htCULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCULShadow(on root: SCNNode) {
        if root.childNode(withName: "htCULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCULShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
