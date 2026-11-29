import SceneKit
import UIKit

/// Soft HT SoftBandCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMWBlooms(on: root)
        addKMWStems(on: root)
        addKMWLeaves(on: root)
        addKMWBees(on: root)
        addKMWDew(on: root)
        addKMWGrass(on: root)
        addKMWButterfly(on: root)
        addKMWStone(on: root)
        addKMWSoil(on: root)
        addKMWCloth(on: root)
        addKMWBase(on: root)
        addKMWShadow(on: root)
        polishSoftBandCaseBarnMossCrestMaterials(on: root)
    }

    private static func addKMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMWStems(on root: SCNNode) {
        if root.childNode(withName: "htKMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMWBees(on root: SCNNode) {
        if root.childNode(withName: "htKMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMWDew(on root: SCNNode) {
        if root.childNode(withName: "htKMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMWStone(on root: SCNNode) {
        if root.childNode(withName: "htKMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMWBase(on root: SCNNode) {
        if root.childNode(withName: "htKMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
