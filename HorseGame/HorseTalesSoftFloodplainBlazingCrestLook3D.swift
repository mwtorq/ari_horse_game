import SceneKit
import UIKit

/// Soft HT SoftFloodplainBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFloodplainBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFldBlooms(on: root)
        addFldStems(on: root)
        addFldLeaves(on: root)
        addFldBees(on: root)
        addFldDew(on: root)
        addFldGrass(on: root)
        addFldButterfly(on: root)
        addFldStone(on: root)
        addFldSoil(on: root)
        addFldCloth(on: root)
        addFldBase(on: root)
        addFldShadow(on: root)
        polishSoftFloodplainBlazingCrestMaterials(on: root)
    }

    private static func addFldBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFldBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFloodplainBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFldStems(on root: SCNNode) {
        if root.childNode(withName: "htFldStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFloodplainBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFldLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFldLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFloodplainBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFldBees(on root: SCNNode) {
        if root.childNode(withName: "htFldBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFloodplainBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFldDew(on root: SCNNode) {
        if root.childNode(withName: "htFldDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFloodplainBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFldGrass(on root: SCNNode) {
        if root.childNode(withName: "htFldGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFloodplainBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFldButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFldButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFloodplainBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFldStone(on root: SCNNode) {
        if root.childNode(withName: "htFldStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFloodplainBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFldSoil(on root: SCNNode) {
        if root.childNode(withName: "htFldSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFloodplainBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFldCloth(on root: SCNNode) {
        if root.childNode(withName: "htFldCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFloodplainBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFldBase(on root: SCNNode) {
        if root.childNode(withName: "htFldBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFloodplainBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFldShadow(on root: SCNNode) {
        if root.childNode(withName: "htFldShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFldShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFloodplainBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFloodplainBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
