import SceneKit
import UIKit

/// Soft HT SoftSkidBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkidBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBRBlooms(on: root)
        addFBRStems(on: root)
        addFBRLeaves(on: root)
        addFBRBees(on: root)
        addFBRDew(on: root)
        addFBRGrass(on: root)
        addFBRButterfly(on: root)
        addFBRStone(on: root)
        addFBRSoil(on: root)
        addFBRCloth(on: root)
        addFBRBase(on: root)
        addFBRShadow(on: root)
        polishSoftSkidBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkidBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBRStems(on root: SCNNode) {
        if root.childNode(withName: "htFBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkidBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkidBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBRBees(on root: SCNNode) {
        if root.childNode(withName: "htFBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkidBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBRDew(on root: SCNNode) {
        if root.childNode(withName: "htFBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkidBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkidBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkidBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBRStone(on root: SCNNode) {
        if root.childNode(withName: "htFBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkidBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkidBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkidBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBRBase(on root: SCNNode) {
        if root.childNode(withName: "htFBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkidBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkidBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkidBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
