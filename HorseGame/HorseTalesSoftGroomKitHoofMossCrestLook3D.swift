import SceneKit
import UIKit

/// Soft HT SoftGroomKitHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKEBlooms(on: root)
        addHKEStems(on: root)
        addHKELeaves(on: root)
        addHKEBees(on: root)
        addHKEDew(on: root)
        addHKEGrass(on: root)
        addHKEButterfly(on: root)
        addHKEStone(on: root)
        addHKESoil(on: root)
        addHKECloth(on: root)
        addHKEBase(on: root)
        addHKEShadow(on: root)
        polishSoftGroomKitHoofMossCrestMaterials(on: root)
    }

    private static func addHKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKEStems(on root: SCNNode) {
        if root.childNode(withName: "htHKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKEBees(on root: SCNNode) {
        if root.childNode(withName: "htHKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKEDew(on root: SCNNode) {
        if root.childNode(withName: "htHKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKEStone(on root: SCNNode) {
        if root.childNode(withName: "htHKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKESoil(on root: SCNNode) {
        if root.childNode(withName: "htHKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKECloth(on root: SCNNode) {
        if root.childNode(withName: "htHKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKEBase(on root: SCNNode) {
        if root.childNode(withName: "htHKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
