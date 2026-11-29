import SceneKit
import UIKit

/// Soft HT SoftVaccineVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVaccineVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKIBlooms(on: root)
        addCKIStems(on: root)
        addCKILeaves(on: root)
        addCKIBees(on: root)
        addCKIDew(on: root)
        addCKIGrass(on: root)
        addCKIButterfly(on: root)
        addCKIStone(on: root)
        addCKISoil(on: root)
        addCKICloth(on: root)
        addCKIBase(on: root)
        addCKIShadow(on: root)
        polishSoftVaccineVialMossCrestMaterials(on: root)
    }

    private static func addCKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVaccineVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKIStems(on root: SCNNode) {
        if root.childNode(withName: "htCKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVaccineVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVaccineVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKIBees(on root: SCNNode) {
        if root.childNode(withName: "htCKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVaccineVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKIDew(on root: SCNNode) {
        if root.childNode(withName: "htCKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVaccineVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVaccineVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVaccineVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKIStone(on root: SCNNode) {
        if root.childNode(withName: "htCKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVaccineVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKISoil(on root: SCNNode) {
        if root.childNode(withName: "htCKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaccineVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKICloth(on root: SCNNode) {
        if root.childNode(withName: "htCKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaccineVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKIBase(on root: SCNNode) {
        if root.childNode(withName: "htCKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaccineVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVaccineVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVaccineVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
