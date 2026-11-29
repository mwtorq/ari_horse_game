import SceneKit
import UIKit

/// Soft HT SoftBradPointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBradPointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDTBlooms(on: root)
        addDDTStems(on: root)
        addDDTLeaves(on: root)
        addDDTBees(on: root)
        addDDTDew(on: root)
        addDDTGrass(on: root)
        addDDTButterfly(on: root)
        addDDTStone(on: root)
        addDDTSoil(on: root)
        addDDTCloth(on: root)
        addDDTBase(on: root)
        addDDTShadow(on: root)
        polishSoftBradPointMossCrestMaterials(on: root)
    }

    private static func addDDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBradPointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDTStems(on root: SCNNode) {
        if root.childNode(withName: "htDDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBradPointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBradPointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDTBees(on root: SCNNode) {
        if root.childNode(withName: "htDDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBradPointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDTDew(on root: SCNNode) {
        if root.childNode(withName: "htDDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBradPointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBradPointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBradPointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDTStone(on root: SCNNode) {
        if root.childNode(withName: "htDDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBradPointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBradPointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBradPointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDTBase(on root: SCNNode) {
        if root.childNode(withName: "htDDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBradPointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBradPointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBradPointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
