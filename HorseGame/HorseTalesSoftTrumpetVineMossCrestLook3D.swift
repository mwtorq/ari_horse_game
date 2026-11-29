import SceneKit
import UIKit

/// Soft HT SoftTrumpetVineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrumpetVineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAONBlooms(on: root)
        addAONStems(on: root)
        addAONLeaves(on: root)
        addAONBees(on: root)
        addAONDew(on: root)
        addAONGrass(on: root)
        addAONButterfly(on: root)
        addAONStone(on: root)
        addAONSoil(on: root)
        addAONCloth(on: root)
        addAONBase(on: root)
        addAONShadow(on: root)
        polishSoftTrumpetVineMossCrestMaterials(on: root)
    }

    private static func addAONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrumpetVineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAONStems(on root: SCNNode) {
        if root.childNode(withName: "htAONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrumpetVineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrumpetVineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAONBees(on root: SCNNode) {
        if root.childNode(withName: "htAONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrumpetVineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAONDew(on root: SCNNode) {
        if root.childNode(withName: "htAONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrumpetVineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAONGrass(on root: SCNNode) {
        if root.childNode(withName: "htAONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrumpetVineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrumpetVineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAONStone(on root: SCNNode) {
        if root.childNode(withName: "htAONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrumpetVineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAONSoil(on root: SCNNode) {
        if root.childNode(withName: "htAONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrumpetVineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAONCloth(on root: SCNNode) {
        if root.childNode(withName: "htAONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrumpetVineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAONBase(on root: SCNNode) {
        if root.childNode(withName: "htAONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrumpetVineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAONShadow(on root: SCNNode) {
        if root.childNode(withName: "htAONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAONShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrumpetVineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrumpetVineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
