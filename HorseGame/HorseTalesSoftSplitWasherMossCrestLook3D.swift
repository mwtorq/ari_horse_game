import SceneKit
import UIKit

/// Soft HT SoftSplitWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplitWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPTBlooms(on: root)
        addCPTStems(on: root)
        addCPTLeaves(on: root)
        addCPTBees(on: root)
        addCPTDew(on: root)
        addCPTGrass(on: root)
        addCPTButterfly(on: root)
        addCPTStone(on: root)
        addCPTSoil(on: root)
        addCPTCloth(on: root)
        addCPTBase(on: root)
        addCPTShadow(on: root)
        polishSoftSplitWasherMossCrestMaterials(on: root)
    }

    private static func addCPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplitWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPTStems(on root: SCNNode) {
        if root.childNode(withName: "htCPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplitWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplitWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPTBees(on root: SCNNode) {
        if root.childNode(withName: "htCPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplitWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPTDew(on root: SCNNode) {
        if root.childNode(withName: "htCPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplitWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplitWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplitWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPTStone(on root: SCNNode) {
        if root.childNode(withName: "htCPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplitWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplitWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplitWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPTBase(on root: SCNNode) {
        if root.childNode(withName: "htCPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplitWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSplitWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplitWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
