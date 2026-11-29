import SceneKit
import UIKit

/// Soft HT SoftMartingaleRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMIBlooms(on: root)
        addGMIStems(on: root)
        addGMILeaves(on: root)
        addGMIBees(on: root)
        addGMIDew(on: root)
        addGMIGrass(on: root)
        addGMIButterfly(on: root)
        addGMIStone(on: root)
        addGMISoil(on: root)
        addGMICloth(on: root)
        addGMIBase(on: root)
        addGMIShadow(on: root)
        polishSoftMartingaleRaceMossCrestMaterials(on: root)
    }

    private static func addGMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMIStems(on root: SCNNode) {
        if root.childNode(withName: "htGMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMIBees(on root: SCNNode) {
        if root.childNode(withName: "htGMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMIDew(on root: SCNNode) {
        if root.childNode(withName: "htGMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMIStone(on root: SCNNode) {
        if root.childNode(withName: "htGMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMISoil(on root: SCNNode) {
        if root.childNode(withName: "htGMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMICloth(on root: SCNNode) {
        if root.childNode(withName: "htGMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMIBase(on root: SCNNode) {
        if root.childNode(withName: "htGMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMartingaleRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
