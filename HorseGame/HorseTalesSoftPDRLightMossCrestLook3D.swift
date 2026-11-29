import SceneKit
import UIKit

/// Soft HT SoftPDRLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPDRLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETMBlooms(on: root)
        addETMStems(on: root)
        addETMLeaves(on: root)
        addETMBees(on: root)
        addETMDew(on: root)
        addETMGrass(on: root)
        addETMButterfly(on: root)
        addETMStone(on: root)
        addETMSoil(on: root)
        addETMCloth(on: root)
        addETMBase(on: root)
        addETMShadow(on: root)
        polishSoftPDRLightMossCrestMaterials(on: root)
    }

    private static func addETMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPDRLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETMStems(on root: SCNNode) {
        if root.childNode(withName: "htETMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPDRLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPDRLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETMBees(on root: SCNNode) {
        if root.childNode(withName: "htETMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPDRLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETMDew(on root: SCNNode) {
        if root.childNode(withName: "htETMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPDRLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETMGrass(on root: SCNNode) {
        if root.childNode(withName: "htETMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPDRLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPDRLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETMStone(on root: SCNNode) {
        if root.childNode(withName: "htETMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPDRLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETMSoil(on root: SCNNode) {
        if root.childNode(withName: "htETMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPDRLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETMCloth(on root: SCNNode) {
        if root.childNode(withName: "htETMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPDRLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETMBase(on root: SCNNode) {
        if root.childNode(withName: "htETMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPDRLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETMShadow(on root: SCNNode) {
        if root.childNode(withName: "htETMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPDRLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPDRLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
