import SceneKit
import UIKit

/// Soft HT SoftJacketHuntBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketHuntBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIRBlooms(on: root)
        addIIRStems(on: root)
        addIIRLeaves(on: root)
        addIIRBees(on: root)
        addIIRDew(on: root)
        addIIRGrass(on: root)
        addIIRButterfly(on: root)
        addIIRStone(on: root)
        addIIRSoil(on: root)
        addIIRCloth(on: root)
        addIIRBase(on: root)
        addIIRShadow(on: root)
        polishSoftJacketHuntBarnMossCrestMaterials(on: root)
    }

    private static func addIIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketHuntBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIRStems(on root: SCNNode) {
        if root.childNode(withName: "htIIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketHuntBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketHuntBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIRBees(on root: SCNNode) {
        if root.childNode(withName: "htIIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketHuntBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIRDew(on root: SCNNode) {
        if root.childNode(withName: "htIIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketHuntBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketHuntBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketHuntBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIRStone(on root: SCNNode) {
        if root.childNode(withName: "htIIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketHuntBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketHuntBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketHuntBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIRBase(on root: SCNNode) {
        if root.childNode(withName: "htIIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketHuntBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketHuntBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketHuntBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
