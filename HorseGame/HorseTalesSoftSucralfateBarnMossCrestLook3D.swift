import SceneKit
import UIKit

/// Soft HT SoftSucralfateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSucralfateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHRBlooms(on: root)
        addGHRStems(on: root)
        addGHRLeaves(on: root)
        addGHRBees(on: root)
        addGHRDew(on: root)
        addGHRGrass(on: root)
        addGHRButterfly(on: root)
        addGHRStone(on: root)
        addGHRSoil(on: root)
        addGHRCloth(on: root)
        addGHRBase(on: root)
        addGHRShadow(on: root)
        polishSoftSucralfateBarnMossCrestMaterials(on: root)
    }

    private static func addGHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSucralfateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHRStems(on root: SCNNode) {
        if root.childNode(withName: "htGHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSucralfateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSucralfateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHRBees(on root: SCNNode) {
        if root.childNode(withName: "htGHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSucralfateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHRDew(on root: SCNNode) {
        if root.childNode(withName: "htGHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSucralfateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSucralfateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSucralfateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHRStone(on root: SCNNode) {
        if root.childNode(withName: "htGHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSucralfateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSucralfateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSucralfateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHRBase(on root: SCNNode) {
        if root.childNode(withName: "htGHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSucralfateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSucralfateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSucralfateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
