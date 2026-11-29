import SceneKit
import UIKit

/// Soft HT SoftMineralSpiritsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMineralSpiritsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIOBlooms(on: root)
        addDIOStems(on: root)
        addDIOLeaves(on: root)
        addDIOBees(on: root)
        addDIODew(on: root)
        addDIOGrass(on: root)
        addDIOButterfly(on: root)
        addDIOStone(on: root)
        addDIOSoil(on: root)
        addDIOCloth(on: root)
        addDIOBase(on: root)
        addDIOShadow(on: root)
        polishSoftMineralSpiritsMossCrestMaterials(on: root)
    }

    private static func addDIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMineralSpiritsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIOStems(on root: SCNNode) {
        if root.childNode(withName: "htDIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMineralSpiritsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMineralSpiritsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIOBees(on root: SCNNode) {
        if root.childNode(withName: "htDIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMineralSpiritsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIODew(on root: SCNNode) {
        if root.childNode(withName: "htDIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMineralSpiritsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMineralSpiritsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMineralSpiritsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIOStone(on root: SCNNode) {
        if root.childNode(withName: "htDIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMineralSpiritsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMineralSpiritsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMineralSpiritsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIOBase(on root: SCNNode) {
        if root.childNode(withName: "htDIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMineralSpiritsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMineralSpiritsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMineralSpiritsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
