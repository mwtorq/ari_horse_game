import SceneKit
import UIKit

/// Soft HT SoftSweatScraperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatScraperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATXBlooms(on: root)
        addATXStems(on: root)
        addATXLeaves(on: root)
        addATXBees(on: root)
        addATXDew(on: root)
        addATXGrass(on: root)
        addATXButterfly(on: root)
        addATXStone(on: root)
        addATXSoil(on: root)
        addATXCloth(on: root)
        addATXBase(on: root)
        addATXShadow(on: root)
        polishSoftSweatScraperMossCrestMaterials(on: root)
    }

    private static func addATXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatScraperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATXStems(on root: SCNNode) {
        if root.childNode(withName: "htATXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatScraperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatScraperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATXBees(on root: SCNNode) {
        if root.childNode(withName: "htATXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatScraperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATXDew(on root: SCNNode) {
        if root.childNode(withName: "htATXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatScraperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATXGrass(on root: SCNNode) {
        if root.childNode(withName: "htATXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatScraperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatScraperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATXStone(on root: SCNNode) {
        if root.childNode(withName: "htATXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatScraperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATXSoil(on root: SCNNode) {
        if root.childNode(withName: "htATXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweatScraperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATXCloth(on root: SCNNode) {
        if root.childNode(withName: "htATXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweatScraperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATXBase(on root: SCNNode) {
        if root.childNode(withName: "htATXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweatScraperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATXShadow(on root: SCNNode) {
        if root.childNode(withName: "htATXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSweatScraperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatScraperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
