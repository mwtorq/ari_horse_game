import SceneKit
import UIKit

/// Soft HT SoftPastureGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATIBlooms(on: root)
        addATIStems(on: root)
        addATILeaves(on: root)
        addATIBees(on: root)
        addATIDew(on: root)
        addATIGrass(on: root)
        addATIButterfly(on: root)
        addATIStone(on: root)
        addATISoil(on: root)
        addATICloth(on: root)
        addATIBase(on: root)
        addATIShadow(on: root)
        polishSoftPastureGateMossCrestMaterials(on: root)
    }

    private static func addATIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATIStems(on root: SCNNode) {
        if root.childNode(withName: "htATIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATILeaves(on root: SCNNode) {
        if root.childNode(withName: "htATILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATIBees(on root: SCNNode) {
        if root.childNode(withName: "htATIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATIDew(on root: SCNNode) {
        if root.childNode(withName: "htATIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATIGrass(on root: SCNNode) {
        if root.childNode(withName: "htATIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATIStone(on root: SCNNode) {
        if root.childNode(withName: "htATIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATISoil(on root: SCNNode) {
        if root.childNode(withName: "htATISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATICloth(on root: SCNNode) {
        if root.childNode(withName: "htATICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATIBase(on root: SCNNode) {
        if root.childNode(withName: "htATIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATIShadow(on root: SCNNode) {
        if root.childNode(withName: "htATIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
