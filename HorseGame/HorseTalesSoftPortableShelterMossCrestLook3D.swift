import SceneKit
import UIKit

/// Soft HT SoftPortableShelterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortableShelterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVIBlooms(on: root)
        addFVIStems(on: root)
        addFVILeaves(on: root)
        addFVIBees(on: root)
        addFVIDew(on: root)
        addFVIGrass(on: root)
        addFVIButterfly(on: root)
        addFVIStone(on: root)
        addFVISoil(on: root)
        addFVICloth(on: root)
        addFVIBase(on: root)
        addFVIShadow(on: root)
        polishSoftPortableShelterMossCrestMaterials(on: root)
    }

    private static func addFVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortableShelterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVIStems(on root: SCNNode) {
        if root.childNode(withName: "htFVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortableShelterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortableShelterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVIBees(on root: SCNNode) {
        if root.childNode(withName: "htFVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortableShelterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVIDew(on root: SCNNode) {
        if root.childNode(withName: "htFVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortableShelterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortableShelterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortableShelterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVIStone(on root: SCNNode) {
        if root.childNode(withName: "htFVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortableShelterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVISoil(on root: SCNNode) {
        if root.childNode(withName: "htFVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPortableShelterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVICloth(on root: SCNNode) {
        if root.childNode(withName: "htFVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPortableShelterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVIBase(on root: SCNNode) {
        if root.childNode(withName: "htFVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPortableShelterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPortableShelterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortableShelterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
