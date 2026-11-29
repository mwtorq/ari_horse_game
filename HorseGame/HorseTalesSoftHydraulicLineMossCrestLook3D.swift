import SceneKit
import UIKit

/// Soft HT SoftHydraulicLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydraulicLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRTBlooms(on: root)
        addCRTStems(on: root)
        addCRTLeaves(on: root)
        addCRTBees(on: root)
        addCRTDew(on: root)
        addCRTGrass(on: root)
        addCRTButterfly(on: root)
        addCRTStone(on: root)
        addCRTSoil(on: root)
        addCRTCloth(on: root)
        addCRTBase(on: root)
        addCRTShadow(on: root)
        polishSoftHydraulicLineMossCrestMaterials(on: root)
    }

    private static func addCRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydraulicLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRTStems(on root: SCNNode) {
        if root.childNode(withName: "htCRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydraulicLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydraulicLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRTBees(on root: SCNNode) {
        if root.childNode(withName: "htCRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydraulicLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRTDew(on root: SCNNode) {
        if root.childNode(withName: "htCRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydraulicLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydraulicLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydraulicLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRTStone(on root: SCNNode) {
        if root.childNode(withName: "htCRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydraulicLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydraulicLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydraulicLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRTBase(on root: SCNNode) {
        if root.childNode(withName: "htCRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydraulicLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydraulicLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydraulicLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
