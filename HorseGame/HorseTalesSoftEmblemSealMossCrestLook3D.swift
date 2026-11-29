import SceneKit
import UIKit

/// Soft HT SoftEmblemSealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemSealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJULBlooms(on: root)
        addJULStems(on: root)
        addJULLeaves(on: root)
        addJULBees(on: root)
        addJULDew(on: root)
        addJULGrass(on: root)
        addJULButterfly(on: root)
        addJULStone(on: root)
        addJULSoil(on: root)
        addJULCloth(on: root)
        addJULBase(on: root)
        addJULShadow(on: root)
        polishSoftEmblemSealMossCrestMaterials(on: root)
    }

    private static func addJULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemSealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJULStems(on root: SCNNode) {
        if root.childNode(withName: "htJULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemSealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemSealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJULBees(on root: SCNNode) {
        if root.childNode(withName: "htJULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemSealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJULDew(on root: SCNNode) {
        if root.childNode(withName: "htJULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemSealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJULGrass(on root: SCNNode) {
        if root.childNode(withName: "htJULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemSealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemSealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJULStone(on root: SCNNode) {
        if root.childNode(withName: "htJULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemSealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJULSoil(on root: SCNNode) {
        if root.childNode(withName: "htJULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJULCloth(on root: SCNNode) {
        if root.childNode(withName: "htJULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJULBase(on root: SCNNode) {
        if root.childNode(withName: "htJULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJULShadow(on root: SCNNode) {
        if root.childNode(withName: "htJULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJULShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemSealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemSealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
