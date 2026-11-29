import SceneKit
import UIKit

/// Soft HT SoftLeadFoilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadFoilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGPBlooms(on: root)
        addEGPStems(on: root)
        addEGPLeaves(on: root)
        addEGPBees(on: root)
        addEGPDew(on: root)
        addEGPGrass(on: root)
        addEGPButterfly(on: root)
        addEGPStone(on: root)
        addEGPSoil(on: root)
        addEGPCloth(on: root)
        addEGPBase(on: root)
        addEGPShadow(on: root)
        polishSoftLeadFoilMossCrestMaterials(on: root)
    }

    private static func addEGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadFoilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGPStems(on root: SCNNode) {
        if root.childNode(withName: "htEGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadFoilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadFoilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGPBees(on root: SCNNode) {
        if root.childNode(withName: "htEGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadFoilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGPDew(on root: SCNNode) {
        if root.childNode(withName: "htEGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadFoilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadFoilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadFoilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGPStone(on root: SCNNode) {
        if root.childNode(withName: "htEGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadFoilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeadFoilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeadFoilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGPBase(on root: SCNNode) {
        if root.childNode(withName: "htEGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeadFoilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLeadFoilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadFoilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
