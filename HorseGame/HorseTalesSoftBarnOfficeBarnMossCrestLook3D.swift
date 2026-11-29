import SceneKit
import UIKit

/// Soft HT SoftBarnOfficeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnOfficeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPBBlooms(on: root)
        addGPBStems(on: root)
        addGPBLeaves(on: root)
        addGPBBees(on: root)
        addGPBDew(on: root)
        addGPBGrass(on: root)
        addGPBButterfly(on: root)
        addGPBStone(on: root)
        addGPBSoil(on: root)
        addGPBCloth(on: root)
        addGPBBase(on: root)
        addGPBShadow(on: root)
        polishSoftBarnOfficeBarnMossCrestMaterials(on: root)
    }

    private static func addGPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnOfficeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPBStems(on root: SCNNode) {
        if root.childNode(withName: "htGPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnOfficeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnOfficeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPBBees(on root: SCNNode) {
        if root.childNode(withName: "htGPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnOfficeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPBDew(on root: SCNNode) {
        if root.childNode(withName: "htGPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnOfficeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnOfficeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnOfficeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPBStone(on root: SCNNode) {
        if root.childNode(withName: "htGPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnOfficeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOfficeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOfficeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPBBase(on root: SCNNode) {
        if root.childNode(withName: "htGPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOfficeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnOfficeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnOfficeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
