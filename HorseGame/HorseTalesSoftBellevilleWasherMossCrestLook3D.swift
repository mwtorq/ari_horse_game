import SceneKit
import UIKit

/// Soft HT SoftBellevilleWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellevilleWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPXBlooms(on: root)
        addCPXStems(on: root)
        addCPXLeaves(on: root)
        addCPXBees(on: root)
        addCPXDew(on: root)
        addCPXGrass(on: root)
        addCPXButterfly(on: root)
        addCPXStone(on: root)
        addCPXSoil(on: root)
        addCPXCloth(on: root)
        addCPXBase(on: root)
        addCPXShadow(on: root)
        polishSoftBellevilleWasherMossCrestMaterials(on: root)
    }

    private static func addCPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellevilleWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPXStems(on root: SCNNode) {
        if root.childNode(withName: "htCPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellevilleWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellevilleWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPXBees(on root: SCNNode) {
        if root.childNode(withName: "htCPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellevilleWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPXDew(on root: SCNNode) {
        if root.childNode(withName: "htCPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellevilleWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellevilleWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellevilleWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPXStone(on root: SCNNode) {
        if root.childNode(withName: "htCPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellevilleWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellevilleWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellevilleWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPXBase(on root: SCNNode) {
        if root.childNode(withName: "htCPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellevilleWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellevilleWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellevilleWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
