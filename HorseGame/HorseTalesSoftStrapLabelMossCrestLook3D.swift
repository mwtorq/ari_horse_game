import SceneKit
import UIKit

/// Soft HT SoftStrapLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNRBlooms(on: root)
        addKNRStems(on: root)
        addKNRLeaves(on: root)
        addKNRBees(on: root)
        addKNRDew(on: root)
        addKNRGrass(on: root)
        addKNRButterfly(on: root)
        addKNRStone(on: root)
        addKNRSoil(on: root)
        addKNRCloth(on: root)
        addKNRBase(on: root)
        addKNRShadow(on: root)
        polishSoftStrapLabelMossCrestMaterials(on: root)
    }

    private static func addKNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNRStems(on root: SCNNode) {
        if root.childNode(withName: "htKNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNRBees(on root: SCNNode) {
        if root.childNode(withName: "htKNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNRDew(on root: SCNNode) {
        if root.childNode(withName: "htKNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNRStone(on root: SCNNode) {
        if root.childNode(withName: "htKNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNRBase(on root: SCNNode) {
        if root.childNode(withName: "htKNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
