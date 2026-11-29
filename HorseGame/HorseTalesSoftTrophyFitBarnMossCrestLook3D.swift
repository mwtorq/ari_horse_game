import SceneKit
import UIKit

/// Soft HT SoftTrophyFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPIBlooms(on: root)
        addIPIStems(on: root)
        addIPILeaves(on: root)
        addIPIBees(on: root)
        addIPIDew(on: root)
        addIPIGrass(on: root)
        addIPIButterfly(on: root)
        addIPIStone(on: root)
        addIPISoil(on: root)
        addIPICloth(on: root)
        addIPIBase(on: root)
        addIPIShadow(on: root)
        polishSoftTrophyFitBarnMossCrestMaterials(on: root)
    }

    private static func addIPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPIStems(on root: SCNNode) {
        if root.childNode(withName: "htIPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPIBees(on root: SCNNode) {
        if root.childNode(withName: "htIPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPIDew(on root: SCNNode) {
        if root.childNode(withName: "htIPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPIStone(on root: SCNNode) {
        if root.childNode(withName: "htIPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPISoil(on root: SCNNode) {
        if root.childNode(withName: "htIPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPICloth(on root: SCNNode) {
        if root.childNode(withName: "htIPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPIBase(on root: SCNNode) {
        if root.childNode(withName: "htIPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTrophyFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
