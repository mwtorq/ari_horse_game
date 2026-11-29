import SceneKit
import UIKit

/// Soft HT SoftUrethanePrimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUrethanePrimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPCBlooms(on: root)
        addEPCStems(on: root)
        addEPCLeaves(on: root)
        addEPCBees(on: root)
        addEPCDew(on: root)
        addEPCGrass(on: root)
        addEPCButterfly(on: root)
        addEPCStone(on: root)
        addEPCSoil(on: root)
        addEPCCloth(on: root)
        addEPCBase(on: root)
        addEPCShadow(on: root)
        polishSoftUrethanePrimerMossCrestMaterials(on: root)
    }

    private static func addEPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUrethanePrimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPCStems(on root: SCNNode) {
        if root.childNode(withName: "htEPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUrethanePrimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUrethanePrimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPCBees(on root: SCNNode) {
        if root.childNode(withName: "htEPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUrethanePrimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPCDew(on root: SCNNode) {
        if root.childNode(withName: "htEPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUrethanePrimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUrethanePrimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUrethanePrimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPCStone(on root: SCNNode) {
        if root.childNode(withName: "htEPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUrethanePrimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrethanePrimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrethanePrimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPCBase(on root: SCNNode) {
        if root.childNode(withName: "htEPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrethanePrimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUrethanePrimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUrethanePrimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
