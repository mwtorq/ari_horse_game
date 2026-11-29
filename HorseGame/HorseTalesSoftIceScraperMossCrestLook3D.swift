import SceneKit
import UIKit

/// Soft HT SoftIceScraperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceScraperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLPBlooms(on: root)
        addDLPStems(on: root)
        addDLPLeaves(on: root)
        addDLPBees(on: root)
        addDLPDew(on: root)
        addDLPGrass(on: root)
        addDLPButterfly(on: root)
        addDLPStone(on: root)
        addDLPSoil(on: root)
        addDLPCloth(on: root)
        addDLPBase(on: root)
        addDLPShadow(on: root)
        polishSoftIceScraperMossCrestMaterials(on: root)
    }

    private static func addDLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceScraperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLPStems(on root: SCNNode) {
        if root.childNode(withName: "htDLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceScraperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceScraperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLPBees(on root: SCNNode) {
        if root.childNode(withName: "htDLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceScraperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLPDew(on root: SCNNode) {
        if root.childNode(withName: "htDLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceScraperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceScraperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceScraperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLPStone(on root: SCNNode) {
        if root.childNode(withName: "htDLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceScraperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceScraperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceScraperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLPBase(on root: SCNNode) {
        if root.childNode(withName: "htDLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceScraperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softIceScraperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceScraperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
