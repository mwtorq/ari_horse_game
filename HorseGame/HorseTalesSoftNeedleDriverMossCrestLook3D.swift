import SceneKit
import UIKit

/// Soft HT SoftNeedleDriverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleDriverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJTBlooms(on: root)
        addCJTStems(on: root)
        addCJTLeaves(on: root)
        addCJTBees(on: root)
        addCJTDew(on: root)
        addCJTGrass(on: root)
        addCJTButterfly(on: root)
        addCJTStone(on: root)
        addCJTSoil(on: root)
        addCJTCloth(on: root)
        addCJTBase(on: root)
        addCJTShadow(on: root)
        polishSoftNeedleDriverMossCrestMaterials(on: root)
    }

    private static func addCJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleDriverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJTStems(on root: SCNNode) {
        if root.childNode(withName: "htCJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleDriverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleDriverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJTBees(on root: SCNNode) {
        if root.childNode(withName: "htCJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleDriverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJTDew(on root: SCNNode) {
        if root.childNode(withName: "htCJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleDriverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleDriverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleDriverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJTStone(on root: SCNNode) {
        if root.childNode(withName: "htCJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleDriverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleDriverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleDriverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJTBase(on root: SCNNode) {
        if root.childNode(withName: "htCJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleDriverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleDriverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleDriverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
