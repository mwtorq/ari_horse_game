import SceneKit
import UIKit

/// Soft HT SoftBuckleStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPRBlooms(on: root)
        addKPRStems(on: root)
        addKPRLeaves(on: root)
        addKPRBees(on: root)
        addKPRDew(on: root)
        addKPRGrass(on: root)
        addKPRButterfly(on: root)
        addKPRStone(on: root)
        addKPRSoil(on: root)
        addKPRCloth(on: root)
        addKPRBase(on: root)
        addKPRShadow(on: root)
        polishSoftBuckleStandBarnMossCrestMaterials(on: root)
    }

    private static func addKPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPRStems(on root: SCNNode) {
        if root.childNode(withName: "htKPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPRBees(on root: SCNNode) {
        if root.childNode(withName: "htKPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPRDew(on root: SCNNode) {
        if root.childNode(withName: "htKPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPRStone(on root: SCNNode) {
        if root.childNode(withName: "htKPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPRBase(on root: SCNNode) {
        if root.childNode(withName: "htKPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
