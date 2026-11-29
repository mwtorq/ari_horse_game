import SceneKit
import UIKit

/// Soft HT SoftStarLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addStgBlooms(on: root)
        addStgStems(on: root)
        addStgLeaves(on: root)
        addStgBees(on: root)
        addStgDew(on: root)
        addStgGrass(on: root)
        addStgButterfly(on: root)
        addStgStone(on: root)
        addStgSoil(on: root)
        addStgCloth(on: root)
        addStgBase(on: root)
        addStgShadow(on: root)
        polishSoftStarLichenCrestMaterials(on: root)
    }

    private static func addStgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStgStems(on root: SCNNode) {
        if root.childNode(withName: "htStgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStgBees(on root: SCNNode) {
        if root.childNode(withName: "htStgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStgDew(on root: SCNNode) {
        if root.childNode(withName: "htStgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStgGrass(on root: SCNNode) {
        if root.childNode(withName: "htStgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStgStone(on root: SCNNode) {
        if root.childNode(withName: "htStgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addStgSoil(on root: SCNNode) {
        if root.childNode(withName: "htStgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStgCloth(on root: SCNNode) {
        if root.childNode(withName: "htStgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStgBase(on root: SCNNode) {
        if root.childNode(withName: "htStgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addStgShadow(on root: SCNNode) {
        if root.childNode(withName: "htStgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStgShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStarLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
