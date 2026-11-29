import SceneKit
import UIKit

/// Soft HT SoftEspalierPearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEspalierPearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOZBlooms(on: root)
        addAOZStems(on: root)
        addAOZLeaves(on: root)
        addAOZBees(on: root)
        addAOZDew(on: root)
        addAOZGrass(on: root)
        addAOZButterfly(on: root)
        addAOZStone(on: root)
        addAOZSoil(on: root)
        addAOZCloth(on: root)
        addAOZBase(on: root)
        addAOZShadow(on: root)
        polishSoftEspalierPearMossCrestMaterials(on: root)
    }

    private static func addAOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEspalierPearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOZStems(on root: SCNNode) {
        if root.childNode(withName: "htAOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEspalierPearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEspalierPearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOZBees(on root: SCNNode) {
        if root.childNode(withName: "htAOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEspalierPearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOZDew(on root: SCNNode) {
        if root.childNode(withName: "htAOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEspalierPearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEspalierPearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEspalierPearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOZStone(on root: SCNNode) {
        if root.childNode(withName: "htAOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEspalierPearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspalierPearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspalierPearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOZBase(on root: SCNNode) {
        if root.childNode(withName: "htAOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspalierPearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspalierPearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEspalierPearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
