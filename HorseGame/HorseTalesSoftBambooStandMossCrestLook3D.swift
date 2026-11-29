import SceneKit
import UIKit

/// Soft HT SoftBambooStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBambooStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANPBlooms(on: root)
        addANPStems(on: root)
        addANPLeaves(on: root)
        addANPBees(on: root)
        addANPDew(on: root)
        addANPGrass(on: root)
        addANPButterfly(on: root)
        addANPStone(on: root)
        addANPSoil(on: root)
        addANPCloth(on: root)
        addANPBase(on: root)
        addANPShadow(on: root)
        polishSoftBambooStandMossCrestMaterials(on: root)
    }

    private static func addANPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBambooStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANPStems(on root: SCNNode) {
        if root.childNode(withName: "htANPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBambooStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBambooStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANPBees(on root: SCNNode) {
        if root.childNode(withName: "htANPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBambooStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANPDew(on root: SCNNode) {
        if root.childNode(withName: "htANPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBambooStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANPGrass(on root: SCNNode) {
        if root.childNode(withName: "htANPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBambooStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBambooStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANPStone(on root: SCNNode) {
        if root.childNode(withName: "htANPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBambooStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANPSoil(on root: SCNNode) {
        if root.childNode(withName: "htANPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBambooStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANPCloth(on root: SCNNode) {
        if root.childNode(withName: "htANPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBambooStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANPBase(on root: SCNNode) {
        if root.childNode(withName: "htANPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBambooStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANPShadow(on root: SCNNode) {
        if root.childNode(withName: "htANPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBambooStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBambooStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
