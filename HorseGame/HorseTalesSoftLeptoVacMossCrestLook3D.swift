import SceneKit
import UIKit

/// Soft HT SoftLeptoVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeptoVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKXBlooms(on: root)
        addCKXStems(on: root)
        addCKXLeaves(on: root)
        addCKXBees(on: root)
        addCKXDew(on: root)
        addCKXGrass(on: root)
        addCKXButterfly(on: root)
        addCKXStone(on: root)
        addCKXSoil(on: root)
        addCKXCloth(on: root)
        addCKXBase(on: root)
        addCKXShadow(on: root)
        polishSoftLeptoVacMossCrestMaterials(on: root)
    }

    private static func addCKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeptoVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKXStems(on root: SCNNode) {
        if root.childNode(withName: "htCKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeptoVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeptoVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKXBees(on root: SCNNode) {
        if root.childNode(withName: "htCKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeptoVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKXDew(on root: SCNNode) {
        if root.childNode(withName: "htCKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeptoVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeptoVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeptoVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKXStone(on root: SCNNode) {
        if root.childNode(withName: "htCKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeptoVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeptoVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeptoVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKXBase(on root: SCNNode) {
        if root.childNode(withName: "htCKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeptoVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeptoVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeptoVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
