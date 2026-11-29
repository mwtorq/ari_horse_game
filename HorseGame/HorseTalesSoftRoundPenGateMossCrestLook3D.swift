import SceneKit
import UIKit

/// Soft HT SoftRoundPenGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXYBlooms(on: root)
        addFXYStems(on: root)
        addFXYLeaves(on: root)
        addFXYBees(on: root)
        addFXYDew(on: root)
        addFXYGrass(on: root)
        addFXYButterfly(on: root)
        addFXYStone(on: root)
        addFXYSoil(on: root)
        addFXYCloth(on: root)
        addFXYBase(on: root)
        addFXYShadow(on: root)
        polishSoftRoundPenGateMossCrestMaterials(on: root)
    }

    private static func addFXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXYStems(on root: SCNNode) {
        if root.childNode(withName: "htFXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXYBees(on root: SCNNode) {
        if root.childNode(withName: "htFXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXYDew(on root: SCNNode) {
        if root.childNode(withName: "htFXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXYStone(on root: SCNNode) {
        if root.childNode(withName: "htFXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXYBase(on root: SCNNode) {
        if root.childNode(withName: "htFXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRoundPenGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
