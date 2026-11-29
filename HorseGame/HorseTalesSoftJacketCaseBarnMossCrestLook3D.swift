import SceneKit
import UIKit

/// Soft HT SoftJacketCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJRBlooms(on: root)
        addIJRStems(on: root)
        addIJRLeaves(on: root)
        addIJRBees(on: root)
        addIJRDew(on: root)
        addIJRGrass(on: root)
        addIJRButterfly(on: root)
        addIJRStone(on: root)
        addIJRSoil(on: root)
        addIJRCloth(on: root)
        addIJRBase(on: root)
        addIJRShadow(on: root)
        polishSoftJacketCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJRStems(on root: SCNNode) {
        if root.childNode(withName: "htIJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJRBees(on root: SCNNode) {
        if root.childNode(withName: "htIJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJRDew(on root: SCNNode) {
        if root.childNode(withName: "htIJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJRStone(on root: SCNNode) {
        if root.childNode(withName: "htIJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJRBase(on root: SCNNode) {
        if root.childNode(withName: "htIJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJacketCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
