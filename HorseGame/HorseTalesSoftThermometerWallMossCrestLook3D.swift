import SceneKit
import UIKit

/// Soft HT SoftThermometerWallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThermometerWallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBRBlooms(on: root)
        addEBRStems(on: root)
        addEBRLeaves(on: root)
        addEBRBees(on: root)
        addEBRDew(on: root)
        addEBRGrass(on: root)
        addEBRButterfly(on: root)
        addEBRStone(on: root)
        addEBRSoil(on: root)
        addEBRCloth(on: root)
        addEBRBase(on: root)
        addEBRShadow(on: root)
        polishSoftThermometerWallMossCrestMaterials(on: root)
    }

    private static func addEBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softThermometerWallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBRStems(on root: SCNNode) {
        if root.childNode(withName: "htEBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softThermometerWallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softThermometerWallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBRBees(on root: SCNNode) {
        if root.childNode(withName: "htEBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softThermometerWallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBRDew(on root: SCNNode) {
        if root.childNode(withName: "htEBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softThermometerWallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softThermometerWallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softThermometerWallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBRStone(on root: SCNNode) {
        if root.childNode(withName: "htEBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softThermometerWallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThermometerWallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThermometerWallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBRBase(on root: SCNNode) {
        if root.childNode(withName: "htEBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThermometerWallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThermometerWallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThermometerWallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
