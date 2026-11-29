import SceneKit
import UIKit

/// Soft HT SoftPasternWrapHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasternWrapHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCUBlooms(on: root)
        addFCUStems(on: root)
        addFCULeaves(on: root)
        addFCUBees(on: root)
        addFCUDew(on: root)
        addFCUGrass(on: root)
        addFCUButterfly(on: root)
        addFCUStone(on: root)
        addFCUSoil(on: root)
        addFCUCloth(on: root)
        addFCUBase(on: root)
        addFCUShadow(on: root)
        polishSoftPasternWrapHoofMossCrestMaterials(on: root)
    }

    private static func addFCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasternWrapHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCUStems(on root: SCNNode) {
        if root.childNode(withName: "htFCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasternWrapHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasternWrapHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCUBees(on root: SCNNode) {
        if root.childNode(withName: "htFCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasternWrapHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCUDew(on root: SCNNode) {
        if root.childNode(withName: "htFCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasternWrapHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasternWrapHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasternWrapHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCUStone(on root: SCNNode) {
        if root.childNode(withName: "htFCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasternWrapHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPasternWrapHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPasternWrapHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCUBase(on root: SCNNode) {
        if root.childNode(withName: "htFCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPasternWrapHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPasternWrapHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasternWrapHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
