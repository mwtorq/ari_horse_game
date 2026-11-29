import SceneKit
import UIKit

/// Soft HT SoftHexNutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHexNutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPPBlooms(on: root)
        addCPPStems(on: root)
        addCPPLeaves(on: root)
        addCPPBees(on: root)
        addCPPDew(on: root)
        addCPPGrass(on: root)
        addCPPButterfly(on: root)
        addCPPStone(on: root)
        addCPPSoil(on: root)
        addCPPCloth(on: root)
        addCPPBase(on: root)
        addCPPShadow(on: root)
        polishSoftHexNutMossCrestMaterials(on: root)
    }

    private static func addCPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHexNutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPPStems(on root: SCNNode) {
        if root.childNode(withName: "htCPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHexNutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHexNutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPPBees(on root: SCNNode) {
        if root.childNode(withName: "htCPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHexNutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPPDew(on root: SCNNode) {
        if root.childNode(withName: "htCPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHexNutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHexNutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHexNutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPPStone(on root: SCNNode) {
        if root.childNode(withName: "htCPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHexNutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHexNutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHexNutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPPBase(on root: SCNNode) {
        if root.childNode(withName: "htCPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHexNutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHexNutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHexNutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
