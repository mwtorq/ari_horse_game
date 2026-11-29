import SceneKit
import UIKit

/// Soft HT SoftTulipBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTulipBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIbjBlooms(on: root)
        addIbjStems(on: root)
        addIbjLeaves(on: root)
        addIbjBees(on: root)
        addIbjDew(on: root)
        addIbjGrass(on: root)
        addIbjButterfly(on: root)
        addIbjStone(on: root)
        addIbjSoil(on: root)
        addIbjCloth(on: root)
        addIbjBase(on: root)
        addIbjShadow(on: root)
        polishSoftTulipBedMossCrestMaterials(on: root)
    }

    private static func addIbjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTulipBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbjStems(on root: SCNNode) {
        if root.childNode(withName: "htIbjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTulipBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTulipBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbjBees(on root: SCNNode) {
        if root.childNode(withName: "htIbjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTulipBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbjDew(on root: SCNNode) {
        if root.childNode(withName: "htIbjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTulipBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbjGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTulipBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTulipBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbjStone(on root: SCNNode) {
        if root.childNode(withName: "htIbjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTulipBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbjSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTulipBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbjCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTulipBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbjBase(on root: SCNNode) {
        if root.childNode(withName: "htIbjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTulipBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbjShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTulipBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTulipBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
