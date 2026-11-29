import SceneKit
import UIKit

/// Soft HT SoftFlatBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlatBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVTBlooms(on: root)
        addCVTStems(on: root)
        addCVTLeaves(on: root)
        addCVTBees(on: root)
        addCVTDew(on: root)
        addCVTGrass(on: root)
        addCVTButterfly(on: root)
        addCVTStone(on: root)
        addCVTSoil(on: root)
        addCVTCloth(on: root)
        addCVTBase(on: root)
        addCVTShadow(on: root)
        polishSoftFlatBitMossCrestMaterials(on: root)
    }

    private static func addCVTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlatBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVTStems(on root: SCNNode) {
        if root.childNode(withName: "htCVTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlatBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlatBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVTBees(on root: SCNNode) {
        if root.childNode(withName: "htCVTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlatBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVTDew(on root: SCNNode) {
        if root.childNode(withName: "htCVTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlatBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlatBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlatBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVTStone(on root: SCNNode) {
        if root.childNode(withName: "htCVTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlatBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlatBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlatBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVTBase(on root: SCNNode) {
        if root.childNode(withName: "htCVTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlatBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlatBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlatBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
