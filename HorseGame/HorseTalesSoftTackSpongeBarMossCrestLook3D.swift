import SceneKit
import UIKit

/// Soft HT SoftTackSpongeBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackSpongeBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFIBlooms(on: root)
        addFFIStems(on: root)
        addFFILeaves(on: root)
        addFFIBees(on: root)
        addFFIDew(on: root)
        addFFIGrass(on: root)
        addFFIButterfly(on: root)
        addFFIStone(on: root)
        addFFISoil(on: root)
        addFFICloth(on: root)
        addFFIBase(on: root)
        addFFIShadow(on: root)
        polishSoftTackSpongeBarMossCrestMaterials(on: root)
    }

    private static func addFFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackSpongeBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFIStems(on root: SCNNode) {
        if root.childNode(withName: "htFFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackSpongeBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackSpongeBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFIBees(on root: SCNNode) {
        if root.childNode(withName: "htFFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackSpongeBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFIDew(on root: SCNNode) {
        if root.childNode(withName: "htFFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackSpongeBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackSpongeBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackSpongeBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFIStone(on root: SCNNode) {
        if root.childNode(withName: "htFFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackSpongeBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFISoil(on root: SCNNode) {
        if root.childNode(withName: "htFFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackSpongeBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFICloth(on root: SCNNode) {
        if root.childNode(withName: "htFFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackSpongeBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFIBase(on root: SCNNode) {
        if root.childNode(withName: "htFFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackSpongeBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackSpongeBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackSpongeBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
