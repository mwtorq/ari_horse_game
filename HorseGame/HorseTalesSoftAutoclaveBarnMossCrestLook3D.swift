import SceneKit
import UIKit

/// Soft HT SoftAutoclaveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutoclaveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFRBlooms(on: root)
        addGFRStems(on: root)
        addGFRLeaves(on: root)
        addGFRBees(on: root)
        addGFRDew(on: root)
        addGFRGrass(on: root)
        addGFRButterfly(on: root)
        addGFRStone(on: root)
        addGFRSoil(on: root)
        addGFRCloth(on: root)
        addGFRBase(on: root)
        addGFRShadow(on: root)
        polishSoftAutoclaveBarnMossCrestMaterials(on: root)
    }

    private static func addGFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutoclaveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFRStems(on root: SCNNode) {
        if root.childNode(withName: "htGFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutoclaveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutoclaveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFRBees(on root: SCNNode) {
        if root.childNode(withName: "htGFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutoclaveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFRDew(on root: SCNNode) {
        if root.childNode(withName: "htGFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutoclaveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutoclaveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutoclaveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFRStone(on root: SCNNode) {
        if root.childNode(withName: "htGFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutoclaveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoclaveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoclaveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFRBase(on root: SCNNode) {
        if root.childNode(withName: "htGFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoclaveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoclaveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutoclaveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
