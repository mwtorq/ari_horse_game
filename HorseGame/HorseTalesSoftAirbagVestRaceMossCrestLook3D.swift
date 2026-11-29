import SceneKit
import UIKit

/// Soft HT SoftAirbagVestRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirbagVestRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNOBlooms(on: root)
        addGNOStems(on: root)
        addGNOLeaves(on: root)
        addGNOBees(on: root)
        addGNODew(on: root)
        addGNOGrass(on: root)
        addGNOButterfly(on: root)
        addGNOStone(on: root)
        addGNOSoil(on: root)
        addGNOCloth(on: root)
        addGNOBase(on: root)
        addGNOShadow(on: root)
        polishSoftAirbagVestRaceMossCrestMaterials(on: root)
    }

    private static func addGNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirbagVestRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNOStems(on root: SCNNode) {
        if root.childNode(withName: "htGNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirbagVestRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirbagVestRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNOBees(on root: SCNNode) {
        if root.childNode(withName: "htGNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirbagVestRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNODew(on root: SCNNode) {
        if root.childNode(withName: "htGNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirbagVestRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirbagVestRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirbagVestRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNOStone(on root: SCNNode) {
        if root.childNode(withName: "htGNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirbagVestRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAirbagVestRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAirbagVestRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNOBase(on root: SCNNode) {
        if root.childNode(withName: "htGNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAirbagVestRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAirbagVestRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirbagVestRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
