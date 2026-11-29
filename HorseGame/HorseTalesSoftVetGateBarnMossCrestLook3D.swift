import SceneKit
import UIKit

/// Soft HT SoftVetGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJLBlooms(on: root)
        addGJLStems(on: root)
        addGJLLeaves(on: root)
        addGJLBees(on: root)
        addGJLDew(on: root)
        addGJLGrass(on: root)
        addGJLButterfly(on: root)
        addGJLStone(on: root)
        addGJLSoil(on: root)
        addGJLCloth(on: root)
        addGJLBase(on: root)
        addGJLShadow(on: root)
        polishSoftVetGateBarnMossCrestMaterials(on: root)
    }

    private static func addGJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJLStems(on root: SCNNode) {
        if root.childNode(withName: "htGJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJLBees(on root: SCNNode) {
        if root.childNode(withName: "htGJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJLDew(on root: SCNNode) {
        if root.childNode(withName: "htGJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJLStone(on root: SCNNode) {
        if root.childNode(withName: "htGJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJLBase(on root: SCNNode) {
        if root.childNode(withName: "htGJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
