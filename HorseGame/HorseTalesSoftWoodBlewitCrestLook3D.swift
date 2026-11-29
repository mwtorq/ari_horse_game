import SceneKit
import UIKit

/// Soft HT SoftWoodBlewitCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodBlewitCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJccBlooms(on: root)
        addJccStems(on: root)
        addJccLeaves(on: root)
        addJccBees(on: root)
        addJccDew(on: root)
        addJccGrass(on: root)
        addJccButterfly(on: root)
        addJccStone(on: root)
        addJccSoil(on: root)
        addJccCloth(on: root)
        addJccBase(on: root)
        addJccShadow(on: root)
        polishSoftWoodBlewitCrestMaterials(on: root)
    }

    private static func addJccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodBlewitCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJccStems(on root: SCNNode) {
        if root.childNode(withName: "htJccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodBlewitCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodBlewitCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJccBees(on root: SCNNode) {
        if root.childNode(withName: "htJccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodBlewitCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJccDew(on root: SCNNode) {
        if root.childNode(withName: "htJccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodBlewitCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJccGrass(on root: SCNNode) {
        if root.childNode(withName: "htJccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodBlewitCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodBlewitCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJccStone(on root: SCNNode) {
        if root.childNode(withName: "htJccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodBlewitCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJccSoil(on root: SCNNode) {
        if root.childNode(withName: "htJccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodBlewitCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJccCloth(on root: SCNNode) {
        if root.childNode(withName: "htJccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodBlewitCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJccBase(on root: SCNNode) {
        if root.childNode(withName: "htJccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodBlewitCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJccShadow(on root: SCNNode) {
        if root.childNode(withName: "htJccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJccShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWoodBlewitCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodBlewitCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
